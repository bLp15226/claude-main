# Connecting Ben's phone to the home laptop

The laptop links itself to Ben's phone whenever it's **on and signed in to Windows**.

## At the laptop: one step

**Make sure it's on, plugged in, and signed in.** If the screen is dark, press a key (or the power
button) and sign in to Windows. That's all. A small **"Claude phone link"** window starts by itself on the
taskbar. Leave it alone.

## On Ben's phone

1. Open the bookmark to **https://claude.ai/code?environment=env_01A3K73QfFt5UGPJW9Q4c4PC**
   (save it to the home screen once). Or: Claude app → **Code** → tap the session named
   **phone-link-…** or **blp-…**.
2. Send **`run hostname`**. The answer must be **`bLp`**. If it says **`vm`**, you're in the cloud: use the
   bookmark instead.

## While Ben is away

- **Don't Shut down or Restart the laptop**, and don't close the "Claude phone link" window.
- **Keep it plugged in.** Closing the lid is fine while it's plugged in.

## If this happens, do this

| What Ben says, or what you see | What to do |
|---|---|
| Ben's messages get no answer | The laptop is off or asleep. Turn it on and sign in to Windows, then wait one minute. |
| Ben's `run hostname` answer is `vm` | He's in a cloud session. He opens the bookmark instead. |
| The "Claude phone link" window says **signed out** | Ben signs it in once: he runs `claude auth login --claudeai` at the laptop. Until then, use Plan B. |
| The laptop says it's updating or restarting | Let it finish, then sign in to Windows. |
| Claude says it hit a usage limit | Nothing is broken. It works again at the time it shows. |
| Nothing else works | Use **Plan B** below. |

**Plan B (takes 1 minute):** on the laptop, Claude opens by itself after Windows sign-in (or click Start,
type `Claude`, press Enter). Click **Code**, then **New session**, type **`phone link`**, press Enter, and
wait for "Phone link ready". On the phone: Claude app → **Code** → tap **"Phone link"** with today's date.

---

*Checked on this laptop (`bLp`) 2026-11-05: Claude Code CLI 2.1.268 started by `start-rc.cmd` from the
Windows Startup folder, Claude desktop app 4.23118. The bookmark address stayed the same across two
restarts that night; if it ever stops working, use the Code-tab list. Phone button names may differ
slightly after app updates.*
