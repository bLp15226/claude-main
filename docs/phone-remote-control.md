# Connecting Ben's phone to the home laptop

Ben's phone controls Claude on the home laptop. For that to work, the laptop has to be
**on, awake, plugged in, and running the Claude app**, with one Claude session started on it.

## At the laptop (about 2 minutes)

1. **Plug in the charger.** Open the lid for these steps.
2. **Wake it up.** Press any key, or the power button if the screen is dark. If Windows asks, sign in.
3. **Open Claude.** It opens by itself after you sign in to Windows. If it isn't on screen, click Start,
   type `Claude`, press Enter.
4. **Click Code**, then click **New session**.
5. **Type `phone link`** and press Enter.
6. **Wait for the reply** that starts with **"Phone link ready"**. That's it: leave the Claude app open.

## On Ben's phone (30 seconds)

1. Open the Claude app and go to **Code**.
2. **Tap the session called "Phone link"** with today's date. Don't start a new session from the top of
   the screen: that one runs in the cloud, not on the laptop.
3. Send **`run hostname`**. The answer must be **`bLp`**. If it says **`vm`**, go back and tap "Phone link".

## While Ben is away

- **Don't Shut down or Restart the laptop.** That cuts Ben off until someone at home turns it back on.
- **Keep it plugged in.** While it's plugged in, closing the lid is fine: the laptop keeps running.
- **Unplugged, don't close the lid.** On battery, closing it puts the laptop to sleep, which also cuts Ben off.

## If this happens, do this

| What Ben says, or what you see | What to do |
|---|---|
| Ben's messages get no answer, or his session looks offline | The laptop is off, asleep, or Claude was closed. Do the laptop steps 1–6 again. Ben then taps the **newest** "Phone link". |
| Ben's `run hostname` answer is `vm` | He opened a cloud session. He goes back to the list and taps "Phone link". Nothing to do at the laptop. |
| Ben can't find "Phone link" on his phone | Check step 6 finished on the laptop. Ben closes and reopens the Claude app on his phone. Check the laptop's Wi-Fi. |
| The laptop says it's updating or restarting | Let it finish, sign in, then do steps 3–6. |
| A black window says "signed out" or "You must be logged in" | That's the old backup method. Close the window and use the steps above. |
| Claude says it hit a usage limit | Nothing is broken. It works again at the time it shows. |
| Claude on the laptop shows a question or an "Allow" button | Read it to Ben over the phone and click what he says. |

---

**For Ben only — the backup.** `start-rc.cmd` (double-click it in the Claude.MD folder) runs the
older command-line link, which lets the phone start new laptop sessions by itself. It needs a one-time
sign-in to Ben's Claude account; the window explains how. Not needed for the steps above.

*Written 2026-11-05 and checked on this laptop (`bLp`): Claude desktop app 4.23118, Claude Code CLI
2.1.268. Button names on the phone may look slightly different after app updates.*
