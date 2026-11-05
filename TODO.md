# To-do: Pedersen App + Premier Haven Co.

Written 2026-11-05 from the repos, `PedersenApp/CLAUDE.md`, the skills repo and the 11-03/11-04 build notes.
Tags: **[Ben]** = only you can do it (passkey, password, money, publishing). **[Claude]** = can run from the phone.
**[Decide]** = needs your call first.

---

## Today, 2026-11-05: Claude's session list (Ben hands-off)
Picked so nothing waits on you. Anything that needs your yes is prepared, not done.
1. **Augur avatar brief: GlowGuard.** It's in both lineups. Scriptor can't write its page until you confirm the brief.
2. **Augur avatar brief: ClipEase.** Also in both lineups.
3. **Fact sheet for both, from TeemDrop (read-only):** size charts, waterproof rating, battery, box + manual, and
   ClipEase's 3-unit shipping figure, which looked off.
4. **Speed fixes in draft theme v2 only, each step backed up:**
   - first check the 3 page layouts for OT / POWR use
   - turn off the unused add-ons in v2
   - turn off page transitions + animations
   - remove the 2 dead script lines

   Uninstalling apps is store-wide, so that stays yours.
5. **Beowulf: a proposal to replace the Amazon step** (now blocked) and drop Google Trends (429 five runs in a
   row). A proposal for an Aurelius ruling only; no doctrine edits.
6. **Pedersen App: add-a-device with a one-time code** (Fix A), on a branch with tests. Not merged, not deployed.
7. **End-of-session receipt + push check.**

**Waiting on you (prepared, not done):** lineup and prices · removing the top-4 "was" prices · the 2 Pedersen
deploys · leaving Pause and Build · store policies.

**Done today, end of session:**
1. ✅ GlowGuard brief → `.claude/skills/augur-research/avatars/glowguard.md` (AWAITING YOUR CONFIRMATION).
   Flags: a competitor sells **"Glow Guard"** collars; demand looks seasonal (Oct–Feb).
2. ✅ ClipEase brief → `.claude/skills/augur-research/avatars/clipease.md` (AWAITING YOUR CONFIRMATION).
   Flags: about 490 active competitor ads; adult reader only, no baby use; no medical/toenail claims.
3. ✅ Fact check:
   - GlowGuard is IPX4, so "splash resistant", not "waterproof".
   - The new GlowGuard source is a strap, so "360° glow" is unconfirmed.
   - **ClipEase Buy-3 landed cost is $28.44, not $25.30** (ledger corrected). It still clears 3×.
   - Still need the supplier for the GlowGuard size chart and the ClipEase box/manual.
4. ✅ v2 speed fixes applied and checksum-verified → `build/v2-speed-2026-11-05/RECEIPT.md`. The live theme is
   untouched. Uninstalling the apps stays yours.
5. ✅ Beowulf proposal → `build/beowulf-amazon-block-2026-11-05/PROPOSAL.md` (needs an Aurelius ruling).
6. ✅ Pedersen App add-a-device code → branch `claude/passkey-add-device` (`fb0afbf`, `60ab8af`). 41 + 23 tests
   pass. **Not merged, not deployed.** Go-live steps are at the top of that branch's CLAUDE.md.

---

## Pedersen App: about 78% of the original plan is built

**How the 78% was worked out (an estimate):** the original plan lists 23 features. All 23 count the same.
18 are built and 2 are half-built (18 + 1 = 19). That leaves 4 not started (19 of 23 is about 78%).
This number covers *built*, not *checked on a real phone with real data*. A lot of the recent work is still unchecked.

- **Built:** Business goals + tasks, Shopify, Facebook Ads (view, pause, budget), suppliers. Google Calendar,
  Family goals + tasks. Workout logging + progress chart + cloud sync. All 6 grocery features. Master calendar,
  realtime sync, installable PWA.
- **Half-built:** voice. Phase 1 personas work; the Claude-powered Phase 2 and the Aurelius voice don't exist yet.
  The Family "humor" voice is in the same state.
- **Not started:** Omnisend (placeholder card only), Hevy (placeholder card only), workout routines written by Claude,
  Spotify voice control.
- **Built but not in the original plan:** passkey sign-in, household members, bills + reminders, the email assistant
  (Outlook + Gmail), Baker's / Walmart / Hy-Vee predicted lists, Home dashboard, two themes + brand, PHC Product
  Review Board.

### Live check: done 2026-11-05 (read-only)
- ✅ **Migrations 0019 + 0020 are applied.** Checked against the live database: the new email-assistant columns,
  `email_briefs` and `product_board_snapshots` all exist. Made-up names used as a control came back "missing".
- ✅ **Email assistant v2 is live.** Last night's 8 PM brief was written by the model (18 items) and reached
  **1 of 1 phones**. So notifications are working again.
- ✅ **Hy-Vee reminders are deployed.** The live `grocery-reminder` reports on Hy-Vee, and the old version didn't know
  Hy-Vee. The Thursday "ends Sunday" push should come after 9 AM today.
- ✅ **The tidy step is on.** Sorts are moving mail out of the inbox ("archived" 2 to 4 per sort). Inferred from the
  job logs; I didn't open the app to check.
- 💲 **Cost:** on 11-04 the assistant used **$0.12 (3 sorts + the brief) ≈ $3.60/month** for ~12 emails a day.
  At 40 emails a day it would be ≈ $11/month. One day of data; check again after a week.
- ❌ **`kroger` is the OLD version.** Called from the signed-in app in Chrome, it answered `Unknown action "deals"`, so
  the Home Groceries card's deals line can't work. **[Ben] Redeploy from your own terminal, inside the PedersenApp
  folder (on `master`):** `npx supabase@2.116.0 functions deploy kroger --no-verify-jwt --project-ref hefywrejwhazzcxqsyyv`.
  Windows Smart App Control blocked this CLI inside Claude's sandbox today (CodeIntegrity log, 08:33). Your own
  terminal uses a different npm cache, where 2.116.0 ran on 10-25. Whether it still runs there is unverified.
- ❌ **`product-board` is the OLD version too.** A `test-push` call from the signed-in app answered `Unknown action.`
  (400), and no notification went out. Phone sign-up still works: the 11-04 brief reached 1 of 1 phones. But
  **Notify this phone** will report a failed test until this is redeployed. **[Ben]**, same terminal, same folder:
  `npx supabase@2.116.0 functions deploy product-board --no-verify-jwt --project-ref hefywrejwhazzcxqsyyv`.
  Then tap **Notify this phone**: a "PHC Review Board, Notifications are on" alert should arrive.

### Check on a real signed-in phone (needs your passkey)
6. **[Ben]** Home cards with real data (Business, Email, Calendar, Bills, Groceries, Workouts).
7. **[Ben]** Settings, then Appearance: does the theme stay the same on a second device?
8. **[Ben]** Workouts: log a set on the phone. Does it show up on the Chromebook?
9. **[Claude]** Did the Sunday Baker's read (scheduled task, first run Nov 1) work? Check the receipt / list data.

### Build next
10. **[Claude]** **Fix A: add a device with a one-time code.** This is the security follow-up to the passkey fix.
    Today a new device can't add its own passkey.
11. **[Decide]** **Voice Phase 2.** It used to be blocked on an Anthropic key. That key now works (the email sorter
    uses it), so the blocker is gone. It has to fit inside the same $15/month.
12. **[Decide]** **Omnisend.** The Omnisend connector is linked to your Claude account. Does that mean PHC has an
    account now? If yes, the card can be built.
13. **[Decide]** **Hevy:** keep the manual logger or pay for Hevy's API tier? **Claude routines** could come with
    Voice Phase 2.
14. **[Decide]** **Spotify voice control.** Still wanted?

### Small leftovers
15. **[Claude]** The browser tab title and installed-app name still say "Command Center".
16. **[Ben]** Zoho is 3 setup steps from connecting. Still wanted, now that Outlook + Gmail work?
17. **[Ben]** Add Leslie to the household. The member view has never been tested with a real member.
18. **[Claude]** Later: move the sorter, bills and grocery reminders from GitHub hourly to `pg_cron`, all together
    (per Aurelius).
19. **[Together]** The "personal touch" polish pass.

---

## Premier Haven Co.: what's been done

- **The generals:** 12 skills (Augur, Beowulf, Centurion, Faber, Herald, Legatus, Quaestor, Scriptor, Vigil, Vitruvius,
  shopify-theme-editor, video-to-hat), plus `/watch` for video intake. Many video intakes are filed into them.
- **Beowulf's product scan** runs Mon/Wed/Fri at 8 PM. It emails the board and posts it to the Pedersen App.
  Last log: 11-02.
- **Draft theme "PHC Product Template v2"** (`160791855334`, not published) has:
  - the master product page blueprint, including Bundle & Save
  - The Haven page (copy v5)
  - its own menu
  - fonts served from PHC's own Shopify file storage
  - a homepage with the fake testimonials, fake "Labor Day 50% OFF" banner and "Hurry! Limited stock" removed

  **The live theme is untouched.** The store is still behind its password page.
- **Product cleanup:** 24 of 26 active products failed the Centurion check (fake ratings, made-up "was" prices,
  health claims). You hid them from all channels on 11-04. Triage: 5 KEEP, 5 PARK, 14 CUT.
- **Top 4 picked:** SoapSense, PawShield, GlowGuard, ClipEase. All four are in TeemDrop's own catalog.
  Quaestor's cost ledger has its first 4 entries.
- **AlignForm:** fake ratings and claim photos are gone, the description is facts only, and the made-up "was" price
  is removed. A new supplier is being lined up.
- **Site speed audit** done: it found what to remove (see #8). Nothing removed yet.

## Premier Haven Co.: to-do

### Live check: done 2026-11-05 (read-only, Shopify)
- ⚠️ **Checkout is switched off.** The store is on Shopify's **Pause and Build** plan. Shopify's help page says checkout
  is deactivated on every sales channel while paused, so nobody can buy even with the password removed. To sell:
  Settings → Plan → pick a paid plan. **You can't switch back to Pause and Build afterwards.** Your call, and best
  done in launch week, not before.
- ✅ Matches the 11-04 notes:
  - password page on
  - live theme untouched; v2 unpublished (last edited 11-04)
  - 51 products: 26 active, **2 on the Online Store** (AlignForm $69.99 with no "was" price, VeloCurl $64.99),
    23 archived, 2 draft
  - top-4 prices unchanged, so Quaestor's 11-04 table still holds
- ✅ **Store policies:** none edited since 2025, so all the "held for Ben" items below still stand.
- 🧾 **Orders:** only 2 ever (Sept 2025, same customer, $39.99 and $0). They look like tests.
- ⚠️ **The top 4 still carry made-up "was" prices:** SoapSense $44.99, PawShield $64.99, GlowGuard $54.99,
  ClipEase $79.99. They're hidden now, but the "was" prices have to come off before any of them is relisted
  (Scriptor bans fake price anchors).
- 🔎 **Beowulf's Wednesday scan ran late, at 8:20 this morning.** 3 new products, all KILL. Board emailed: 9 waiting
  on your call. **Amazon now blocks AI agents** ("Access restricted"), so that scan step is dead until you pick a
  replacement source.

### Top-4 pricing, recomputed (landed = TeemDrop total for 1 unit, read 11-04)
| Product | Price now | Landed | × landed | Price that clears 3× |
|---|---|---|---|---|
| GlowGuard | $34.99 | $8.05 | **4.35×** ✅ | already clears |
| ClipEase | $34.99 | $12.51 | 2.80× | **$37.99** (3.04×), or Buy-2 at 5% off (3.26×) |
| SoapSense | $32.99 | $14.94 | 2.21× | $44.99 (3.01×) |
| PawShield (M) | $39.99 | $21.91 | 1.83× | $65.99 (3.01×) |

**Recommendation (your call):** lead with GlowGuard, and add ClipEase at $37.99 or with Buy-2 tiers. Park SoapSense
and PawShield. At $44.99 and $65.99 they'd need a premium angle that the generics under $20 don't leave room for.

### Decisions only you can make
1. **[Ben]** Fix the store policies:
   - legal business name in the Terms of Service ("Inferno LLC"?)
   - contact phone + email
   - the shipping-policy refund paragraph that contradicts the 30-day refund policy
   - social media links (all placeholders now)
2. **[Decide]** **Pricing for the top 4.** At today's prices only GlowGuard clears 3× its cost. For SoapSense,
   PawShield and ClipEase: raise the price, use Bundle & Save tiers, or cut it. AlignForm is also below 3×.
3. **[Decide]** Quantity tiers (the proposal is in the blueprint, §8).

### Get the top 4 ready to sell
4. **[Claude]** Augur avatar brief for each of the 4. Scriptor won't write a product page until you approve
   the brief.
5. **[Claude]** Fix each product before relisting:
   - ClipEase: remove every infant/newborn claim; get the box + manual
   - GlowGuard: pick the right size chart of the two; state the real waterproof rating
   - SoapSense: no germ or hygiene claims
6. **[Claude]** Build the 4 product pages in v2 using the rebuild playbook (copy, then page, then a Centurion check).
7. **[Claude]** AlignForm: finish the new supplier (TeemDrop SRC00449106 pending). Still open: size, what's in
   the box, and whether the $26.98 cost includes shipping.

### Store speed + launch
8. **[Claude]** Speed fixes in v2:
   - Turn off 4 app add-ons: Ryviu reviews, Deco badges, OT Theme Sections, POWR slider. Check 3 page layouts
     (templates) first; OT and POWR might be used there.
   - Turn off page transitions and animations.
   - Remove 2 unused script lines.
9. **[Ben]** Look at v2 in the Shopify admin theme editor or on your phone. Claude can't get past the store
   password.
10. **[Ben]** Publish v2 and remove the password when you're ready. That's your call, never Claude's.
11. **[Claude]** Centurion pre-launch check, then a Legatus ad campaign plan for the first product.
12. **[Claude]** Omnisend welcome emails for the Founder's 50 signup (if the Omnisend account is live).

### Cleanup
13. **[Decide]** Archive the 14 CUT products? Answer the one open question for each of the 5 PARK products.
14. **[Decide]** Beowulf board: vibrating alarm wristband, neck massager and others are parked until TeemDrop
    prices come in.
15. **[Claude]** Skills repo: commit the uncommitted Beowulf scan-log change. Decide about `scripts/speak-reply.ps1`
    (new file, not tracked yet).
