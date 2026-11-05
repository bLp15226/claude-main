<#
  verify-tonight-2026-11-05.ps1 : READ-ONLY post-deploy check for Ben's 2026-11-05 evening card.

  RUN IT ONLY AFTER BEN SAYS THE DEPLOYS ARE DONE (kroger, product-board, passkey + migration 0021 + push).
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\verify-tonight-2026-11-05.ps1
  Options: -AppDir <PedersenApp folder>  -SiteUrl <production URL>

  What it never does: sign in, create a user, send a notification, write a row, or print a key.
  Every call either reads, or is refused before any work because no user is signed in. The anon key is read
  from PedersenApp\.env and only ever sent as a header to Supabase; it's never printed.

  How each check tells NEW from OLD (worked out from the code, 2026-11-05):
    passkey  : POST {action:'enrol-code'} with no user -> NEW = 401 code "not_signed_in";
               OLD = 400 "Email is required." (the old handler checks email first). No email is sent, so
               nothing can be registered or created.
    0021     : GET /rest/v1/passkey_enrolments with the anon key -> MISSING table = 404 PGRST205;
               present = 401/403 (no anon grant, RLS on) or 200.
    kroger / product-board: both refuse a call without a signed-in user (401/403) in OLD and NEW alike, so this
               script can only prove they're up. Whether kroger knows "deals" and product-board's test push
               are checked in Ben's signed-in Chrome (steps printed at the end).
    frontend : the served JavaScript bundle and files on the production site:
               passkey merged -> bundle has "Adding a new device? Use a code";
               rename merged  -> /push-handler.js says "The Pedersen App", not "Command Center";
               phone-fit (optional 3b) -> bundle has "voice-slot-phone" and the manifest says orientation "any".
#>
param(
  [string]$AppDir = "$HOME\OneDrive\Desktop\PedersenApp",
  [string]$SiteUrl = 'https://the-pedersen-app.vercel.app'
)
$ErrorActionPreference = 'Stop'
$results = New-Object System.Collections.Generic.List[object]
function Add-Result([string]$check, [string]$result, [string]$detail) {
  $results.Add([pscustomobject]@{ Check = $check; Result = $result; Detail = $detail })
}

# -- Supabase URL + anon key from .env (never printed) -------------------------
$envFile = Join-Path $AppDir '.env'
if (-not (Test-Path $envFile)) { throw "No .env at $envFile (pass -AppDir)." }
$vars = @{}
foreach ($line in Get-Content $envFile) {
  if ($line -match '^\s*([A-Z0-9_]+)\s*=\s*(.*?)\s*$') { $vars[$matches[1]] = $matches[2].Trim('"', "'") }
}
$sb = $vars['VITE_SUPABASE_URL']; $anon = $vars['VITE_SUPABASE_ANON_KEY']
if (-not $sb -or -not $anon) { throw "VITE_SUPABASE_URL / VITE_SUPABASE_ANON_KEY missing in $envFile" }
$sb = $sb.TrimEnd('/')
$anonHeaders = @{ apikey = $anon; Authorization = "Bearer $anon" }  # the anon role: no user, nothing to act as

# -- HTTP helper that returns status + body for 4xx/5xx too (Windows PowerShell 5.1) --
function Invoke-Http([string]$method, [string]$url, [hashtable]$headers, [string]$body) {
  try {
    $p = @{ Uri = $url; Method = $method; UseBasicParsing = $true; TimeoutSec = 30 }
    if ($headers) { $p.Headers = $headers }
    if ($body) { $p.Body = $body; $p.ContentType = 'application/json' }
    $r = Invoke-WebRequest @p
    return [pscustomobject]@{ Status = [int]$r.StatusCode; Body = [string]$r.Content }
  } catch {
    $resp = $_.Exception.Response
    if ($resp) {
      $reader = New-Object System.IO.StreamReader($resp.GetResponseStream())
      return [pscustomobject]@{ Status = [int]$resp.StatusCode; Body = $reader.ReadToEnd() }
    }
    return [pscustomobject]@{ Status = 0; Body = $_.Exception.Message }
  }
}
function Short([string]$s) { if (-not $s) { return '' }; $t = ($s -replace '\s+', ' '); if ($t.Length -gt 120) { $t.Substring(0, 120) + '...' } else { $t } }

# -- 1. passkey function: the NEW version (add-a-device) is live ---------------
$r = Invoke-Http 'POST' "$sb/functions/v1/passkey" $anonHeaders '{"action":"enrol-code"}'
if ($r.Status -eq 401 -and $r.Body -match 'not_signed_in') { Add-Result 'passkey function is the new version' 'PASS' '401 not_signed_in (knows enrol-code)' }
elseif ($r.Status -eq 400 -and $r.Body -match 'Email is required') { Add-Result 'passkey function is the new version' 'FAIL' 'still the OLD version (400 Email is required): run the passkey deploy' }
else { Add-Result 'passkey function is the new version' 'FAIL' "unexpected: $($r.Status) $(Short $r.Body)" }

# -- 2. migration 0021: passkey_enrolments exists ------------------------------
$r = Invoke-Http 'GET' "$sb/rest/v1/passkey_enrolments?select=id&limit=1" $anonHeaders $null
if ($r.Status -eq 404 -or $r.Body -match 'PGRST205|does not exist|Could not find the table') { Add-Result 'migration 0021 applied (passkey_enrolments)' 'FAIL' "table missing: $($r.Status) $(Short $r.Body)" }
elseif ($r.Status -in 200, 401, 403) { Add-Result 'migration 0021 applied (passkey_enrolments)' 'PASS' "table present ($($r.Status): anon is $(if ($r.Status -eq 200) { 'allowed but sees no rows' } else { 'refused, as designed' }))" }
else { Add-Result 'migration 0021 applied (passkey_enrolments)' 'FAIL' "unexpected: $($r.Status) $(Short $r.Body)" }

# -- 3. kroger + product-board are up (version is checked in Chrome) -----------
$r = Invoke-Http 'POST' "$sb/functions/v1/kroger" $anonHeaders '{"action":"deals"}'
if ($r.Status -eq 401) { Add-Result 'kroger function is up' 'PASS' 'refuses a call with no user (401), as designed. "deals" itself: CHECK IN CHROME' }
else { Add-Result 'kroger function is up' 'FAIL' "unexpected: $($r.Status) $(Short $r.Body)" }

$r = Invoke-Http 'POST' "$sb/functions/v1/product-board" $anonHeaders '{"action":"latest"}'
if ($r.Status -eq 403) { Add-Result 'product-board function is up' 'PASS' 'refuses a non-owner (403), as designed. Test push: CHECK IN CHROME / ask Ben' }
else { Add-Result 'product-board function is up' 'FAIL' "unexpected: $($r.Status) $(Short $r.Body)" }

# -- 4. the frontend Vercel is serving -----------------------------------------
$site = Invoke-Http 'GET' "$SiteUrl/?verify=$(Get-Random)" $null $null
$bundle = $null
if ($site.Status -eq 200 -and $site.Body -match 'src="(/assets/index-[^"]+\.js)"') {
  $js = Invoke-Http 'GET' "$SiteUrl$($matches[1])" $null $null
  if ($js.Status -eq 200) { $bundle = $js.Body }
}
if (-not $bundle) {
  Add-Result 'production site + JS bundle readable' 'FAIL' "home page $($site.Status); bundle not found"
} else {
  Add-Result 'production site + JS bundle readable' 'PASS' "$SiteUrl"
  if ($bundle.Contains('Adding a new device? Use a code')) { Add-Result 'add-a-device screen is served (passkey merged + pushed)' 'PASS' 'sign-in screen has "Adding a new device? Use a code"' }
  else { Add-Result 'add-a-device screen is served (passkey merged + pushed)' 'FAIL' 'not in the served bundle: merged and pushed? Vercel can take a minute' }
  if ($bundle.Contains('voice-slot-phone')) { Add-Result 'phone fix is served (optional step 3b)' 'PASS' 'mic slot in the header is in the bundle' }
  else { Add-Result 'phone fix is served (optional step 3b)' 'NOT YET' 'not in the bundle; fine if Ben skipped 3b' }
}

$ph = Invoke-Http 'GET' "$SiteUrl/push-handler.js?verify=$(Get-Random)" $null $null
if ($ph.Status -eq 200 -and $ph.Body.Contains('The Pedersen App') -and -not $ph.Body.Contains('Command Center')) { Add-Result 'rename is served (push-handler.js)' 'PASS' 'notification fallback says "The Pedersen App"' }
elseif ($ph.Status -eq 200) { Add-Result 'rename is served (push-handler.js)' 'NOT YET' 'still "Command Center"; fine if Ben skipped the optional rename merge' }
else { Add-Result 'rename is served (push-handler.js)' 'FAIL' "push-handler.js: $($ph.Status)" }

$mf = Invoke-Http 'GET' "$SiteUrl/manifest.webmanifest?verify=$(Get-Random)" $null $null
if ($mf.Status -eq 200 -and $mf.Body -match '"orientation"\s*:\s*"any"') { Add-Result 'rotation allowed in the manifest (step 3b)' 'PASS' 'orientation "any"' }
elseif ($mf.Status -eq 200) { Add-Result 'rotation allowed in the manifest (step 3b)' 'NOT YET' 'still portrait; fine if Ben skipped 3b' }
else { Add-Result 'rotation allowed in the manifest (step 3b)' 'FAIL' "manifest: $($mf.Status)" }

# -- report --------------------------------------------------------------------
$results | Format-Table -AutoSize -Wrap | Out-String -Width 200 | Write-Output
$fails = @($results | Where-Object { $_.Result -eq 'FAIL' }).Count
Write-Output "FAIL: $fails   PASS: $(@($results | Where-Object { $_.Result -eq 'PASS' }).Count)   NOT YET: $(@($results | Where-Object { $_.Result -eq 'NOT YET' }).Count)"
Write-Output @'

CHECK IN CHROME (Claude in Chrome, Ben's signed-in tab of the app; reading only):
  1. kroger "deals": open /home. The Groceries card's Baker's line must read "N on sale", "No sales on your usuals
     at Baker's right now" or "Baker's prices are out of date". If it shows Unknown action "deals", kroger is
     still the OLD version.
  2. product-board: open Business -> Product Review Board. It loads the latest snapshot. The TEST PUSH sends a real
     notification, so don't press it; ask Ben whether his own tap on "Notify this phone" brought the
     "PHC Review Board - Notifications are on" alert.
  3. passkey: open Settings. "Add a device" is there. DON'T press "Get a code" (it writes a code row); that one is
     Ben's step on the card.
'@
if ($fails -gt 0) { exit 1 }
