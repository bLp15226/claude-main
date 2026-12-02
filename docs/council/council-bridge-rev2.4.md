---
title: "Council Bridge: Architecture Proposal"
author: Aurelius (Claude)
date: 2026-11-30
revision: 2.4 (after Veritas's block, task T-20261130-664053; ChatGPT's replies CB-2026-11-30-01-R and CB-2026-11-30-02-R; and Veritas's re-reviews, tasks T-20261130-ea2ce8 and T-20261201-7ad4b9)
source: exported from Ben's Claude Docs doc of the same name; the diagram is described in text
status: for Veritas's re-review, then Ben's decision. Nothing here is built.
---

# Council Bridge: Architecture Proposal

**Recommendation: test one shared Google Drive folder first, reached by ChatGPT through a separate Google account that holds only approved, non-sensitive documents.** If the test passes, Claude uses its existing Drive connector and ChatGPT its own Google Drive app, with no custom server. Veritas keeps working through the council runner on the laptop and never touches the folder; its model runs on OpenAI's servers, so nothing in this plan is fully local.

The first milestone is a round trip with made-up test files, then the PHC roster. The riskiest leg is ChatGPT writing back: OpenAI's help page says its Drive app can create and update files, but doesn't say whether Plus allows it. If ChatGPT can't write on its own, the milestone is unmet, and any manual workaround becomes a separate decision for Ben.

**Revised 30 Nov after Veritas blocked the first version** (task T-20261130-664053: 3 major and 5 moderate findings, all accepted). The fixes are separate permissions per subfolder, made-up test files before real ones, a Generated area kept apart from Approved, one approval record in the council log, message IDs and round counts, and an owner and refresh rule for each kind of information.

**Revision 2.1, later on 30 Nov, adds ChatGPT's round-1 controls** (reply CB-2026-11-30-01-R, kept beside this file as `2026-11-30-chatgpt-reply-r1.md`). Aurelius accepted six of the seven and found one already covered. The biggest one was a real gap: Google Drive lets editors change sharing by default, so ChatGPT could have shared Proposals or Messages onward. That setting is now off, and the test proves it with Drive's own refusal. Also new: a content hash on every approval, append-only messages, a written shutdown procedure, a fresh-conversation retrieval test, and a data-controls review before any real file goes in.

**Revision 2.2, the same night, closes ChatGPT's round 2** (reply CB-2026-11-30-02-R, kept as `2026-11-30-chatgpt-reply-r2.md`). The main fix (A06): promotion is now defined as a copy, with both file IDs and a hash check on the copy, and Stage B no longer edits an approved file to test freshness. Also: messages are append-only by convention, not something Drive enforces (D-R2-02); the onward-sharing test includes a file the council account created (D-R2-01); Ben's access to Veritas's unedited findings is stated (A04); ChatGPT's seat regains creative and operational assessments (A03); and the long-term, every-project goals stay on the roadmap as requirements (A01, A02, A05).

**Revision 2.3, 1 Dec, answers Veritas's re-review** (task T-20261130-ea2ce8). Veritas withdrew six of its eight findings, lowered two, and raised three new ones; Aurelius accepted all five that are open. The main fix (V9, MAJOR): onward-sharing tests use made-up files only, sent to an address Ben controls, and Stage B no longer repeats one with a real proposal. Also: Ben checks the connected Google account on Google's side, not by asking ChatGPT (V2); the sharing tests cover Messages as well as Proposals, and the shutdown removes direct file shares (V10); a promoted copy is checked while it's still private (V11); and the roster refreshes when any skill file it draws on changes (V8). Stage A and Stage B now have separate gates.

**Revision 2.4, 1 Dec, answers Veritas's check of 2.3** (task T-20261201-7ad4b9). Veritas would approve Stage A with made-up files, subject to Ben's yes. It withdrew V2 and V8, kept V9, V10 and V11 on narrower points, and added a minor V12; Aurelius accepted all four. The fixes: real content goes into Proposals or Messages only if Ben *accepts* decision 12, not merely rules on it (V9); the shutdown names which account removes each direct share, and Stage A rehearses it (V10); a failed check after a file reaches Approved has its own recovery (V11); and Stage B's steps are written out instead of pointing at other steps (V12).

"Aurelius" and "CODE" in the brief are the same agent, Claude Code, so this proposal treats them as one participant.

## 1–2. What works today, and the limits

Only Claude's side is verified. Every ChatGPT capability below comes from OpenAI's help pages, read on 30 Nov 2026; none has been tested on Ben's Plus account, and the proof of concept is how each one gets settled.

| Capability | Evidence | Scope and notes |
| --- | --- | --- |
| Claude reads and writes Google Drive files | Connector live in this session; untested for this use | Sees Ben's whole main Drive today; this plan adds nothing to that. |
| Claude reads and writes the git repos and runs the local council | Verified, in daily use | Laptop only. |
| ChatGPT finds and reads Drive files in regular chat | Documented, plan not named; ChatGPT reports the Google Drive app **available, not installed** on Ben's account (30 Nov) | [Google Drive app help](https://help.openai.com/articles/10929079): availability "depends on your ChatGPT plan." |
| ChatGPT creates or updates Drive files | Documented, plan not named; untested on Plus | Same page: needs matching Google permissions; ChatGPT may ask to confirm. |
| ChatGPT runs scheduled or event-triggered tasks | Documented for Plus; untested | [Tasks help](https://help.openai.com/en/articles/10291617): Plus gets 5 active tasks; event-triggered tasks respond to Gmail, Slack or GitHub. Drive isn't named for tasks, and a task that changes external data may pause for approval. Not used in this plan (see Stage C). |
| ChatGPT reads a GitHub repo | Documented as read-only; plan scope unclear | [GitHub app help](https://help.openai.com/articles/11145903): some plans get it only in deep research or agent mode. |
| ChatGPT writes to GitHub | Documented as unavailable in chat | Same page points to Codex for commits. |
| ChatGPT uses a custom MCP server | Documented for other plans; Plus not named | [Custom MCP help](https://help.openai.com/en/articles/12584461-developer-mode-and-mcp-apps-in-chatgpt): Business and Enterprise/Edu on the web; Pro read/fetch only. |
| Veritas's processing | Known from how Codex works | The Codex CLI runs on the laptop, but its model runs on OpenAI's servers. Only the staging and the privacy scan are local. |
| Either side reads the other's conversations | Unavailable | No supported bridge. One OpenAI account doesn't connect ChatGPT and Codex. |
| Either side starts a conversation with the other | Unavailable | Each acts only when Ben opens it or a scheduled task runs; neither can message the other directly. |
| OpenAI API | Available, billed separately | Not covered by Plus; not used here. |

**Limits that shape the design:**

- **Nothing here is real-time.** ChatGPT sees the folder only while Ben has a chat open, and Claude only in a session or a scheduled task. Scheduled tasks on both sides could change that later, but an agent acting unattended breaks the current council rules, so it's Stage C, a separate decision.
- **The ChatGPT Drive app is account-wide.** Connected to Ben's main Google account, ChatGPT could reach everything there, including the laptop backup and personal documents. That's why the council gets its own account, with sharing set per subfolder.
- **Revocation stops new reads only.** Disconnecting the app or unsharing a folder can't recall what a participant already read or kept in a chat.
- **Plus availability is the main unknown.** The proof of concept settles it, and a failure counts as a failure, not a pass with a workaround.

## 3. Recommended architecture

The shared Drive folder is the first candidate to test, because it's the only approach with a documented read and write path for ChatGPT that needs no custom build. The documentation doesn't name Plus, so the test decides.

| Approach | Cost | Security | Effort and upkeep | ChatGPT read / write | Communication | More projects | Verdict |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Shared Drive folder, separate account | $0 if Plus allows it | Good with per-subfolder sharing; Google holds the files | Low; Claude refreshes generated files | Read and write documented, untested on Plus | Message files | A folder per project, shared separately | **Test first** |
| Git repo of approved docs | $0 | Good, private repo | Low, already in use | Read-only; maybe deep research only | None for ChatGPT | A repo or folder per project | Source of truth, not the meeting place |
| Custom MCP connector | Free-tier hosting; may need a paid ChatGPT plan | A public endpoint and OAuth to secure | High build and upkeep | Not on Plus as documented | Both ways | Good | Revisit only on a plan that supports it |
| OpenAI API | Per-token charges | Keys to manage | Medium | A new model without Ben's ChatGPT context | Programmatic | Good | Reject |
| Synced laptop folder | $0 | Risky: the laptop backup already syncs to the main Drive | Low | Same as the Drive folder | Same | Same | Not needed: Claude writes files directly |
| Pedersen App page | $0, plus a deploy | Household data in the same project | Medium | ChatGPT can't sign in | Display only | Limited | Later, read-only display |

**How it works:**

- **Four subfolders.** *Generated*: Claude's fresh copies, waiting for Ben. *Approved*: only revisions Ben approved. *Proposals* and *Messages*: where ChatGPT and Claude write.
- **Promotion is a copy, and needs Ben's approval of the exact revision.** After Ben approves a Generated file's revision, Claude makes a copy holding exactly that text inside Generated, where ChatGPT can't see it, and checks the copy's hash there. Only then does Claude move that same file into Approved and re-check that its file ID and hash didn't change. Both file IDs and the hash go in the council log. If the check in Generated fails, the copy stays there, the approval is void and Ben is told. If the check after the move fails, or can't be done, promotion stops: the file comes out of Approved at once (Claude moves it, or Ben does if the connector can't), Claude confirms it's gone from Approved, the approval is void, and Ben is told ChatGPT may have seen it. Whether Claude's Drive connector can move a file between folders is unverified; Stage A tests it. The Generated original stays as the record. An Approved file is never edited in place: a change starts over as a new draft in Generated, gets a fresh approval and a new copy, and the old Approved copy moves back to Generated, marked superseded. Generated files never go into Veritas's approved context on the laptop.
- **One approval record.** The council log on the laptop is the only place an approval counts: Ben's words in chat, recorded there by Aurelius word for word with the Drive file ID, revision, action and a SHA-256 hash of the exact text Ben approved, or Ben's own `council.ps1 rule`. Before promoting, Aurelius re-reads the file and recomputes the hash; if it differs, the approval is void and Ben is asked again. Nothing in the folder authorizes anything.
- **Messages carry their own bookkeeping, and are append-only by convention.** One file per message, never edited. Each has a message ID, thread ID, round number, sender, recipient, project, timestamp, message, evidence, response, status (open, answered, closed) and "owner decision needed." Drive can't enforce append-only: an editor can change or delete a file, and a change made before Aurelius logs it can't be detected. So the council log keeps the full text and hash of each message as it was read, and a file that no longer matches is treated as a new, unrecorded message. Aurelius marks each message processed when he reads it. A reply is a new file that names the message it answers (in_reply_to).
- **Loop control.** No agent answers on its own; each message waits for a session Ben opens. A thread stops after round 2 and goes to Ben.
- **Review queue (phase 3).** Keyed by repository, pull request and commit, with separate fields for the reviewed commit, the pending commit, waiting for capacity, Veritas's verdict and Ben's decision, each linked to its council-log record. A new commit shows "awaiting review" even if an older one was approved. ChatGPT's strategic proposals go in the same queue with their own verdict field, kept apart from Veritas's technical verdict; the two are never merged into one approval.

### Where each kind of information lives

| Information (from the brief) | Authoritative home | Published to the folder by | Refresh rule | Now? |
| --- | --- | --- | --- | --- |
| PHC specialist roster | `.claude/skills/INDEX.md` and each skill file | Claude, generated | Regenerated when the index, or any skill-file field the roster shows (version, lane, handoffs, gaps), changes; each new revision needs Ben's approval; the old copy is superseded | Yes, the test |
| ChatGPT's research and assessments | Proposals and Messages | ChatGPT | Each file is new; nothing is overwritten | Yes |
| Approved doctrine | The skill files | Claude, files Ben picks | After each doctrine filing | Later |
| Decision history and review findings | The council log | Claude, generated summary | After each ruling or review | Phase 3 |
| Project status, priorities, blockers | No single home today | | | Deferred: Ben picks a home |
| Active tasks and completed work | No single home today | | | Deferred: backlog |
| Master project registry | None today | | | Deferred |
| Strategic objectives | Business goals in the Pedersen App (household project) | | | Deferred: separate decision |
| Technical documentation | Each repository | Claude, approved files only | On merge | Deferred |
| Deliverables and assets | Where each was made (Claude Docs, Shopify, Drive) | Links only | | Deferred |

Every row marked deferred stays a requirement on the backlog, not a dropped one.

## 4. Information and communication flow

**[The diagram, described in text for this review]** Ben (owner, final say on every change) chats with Aurelius (and gives approvals there) and with ChatGPT (and can disconnect its Drive access); he owns the council folder. The council folder (Google Drive) has four subfolders: Generated (waits for Ben), Approved (ChatGPT: view only), Proposals (ChatGPT can add), Messages (the council log keeps the record). Aurelius (Claude Code, laptop: writes Generated, promotes approved files, reads proposals) reads and writes the folder and records approvals in the laptop's council log. ChatGPT (council account only: views Approved, adds proposals, posts messages) reads and writes the folder. Veritas (Codex CLI on the laptop; its model runs at OpenAI) talks only to Aurelius through the council runner. On the laptop: the council log (the only approval record) and git (source of truth for docs), which feeds Generated, stamped. Kept out of the folder: family, school, money, passwords, app data.

Claude and ChatGPT meet only inside the folder, each with its own permissions per subfolder. Ben's approvals count only when they're recorded in the council log on the laptop, and Veritas talks only to Aurelius through the council runner. Ben can cut ChatGPT off by disconnecting its Drive app or unsharing a subfolder.

## 5–6. Permissions and security

Only Ben approves, and only the council log records it. ChatGPT and Veritas each keep an independent voice, and neither can change the other's work.

| Participant | Generated | Approved | Proposals and Messages | Approve | Open Veritas reviews | Household data |
| --- | --- | --- | --- | --- | --- | --- |
| Ben (owner) | Owns | Owns | Owns | Yes, recorded in the council log | Yes | Yes |
| Aurelius (Claude Code) | Writes | Promotes after Ben approves | Reads and writes | No | Yes, through the runner | Builds the app; never copies its data into the folder |
| ChatGPT (council account) | No access | View only | Edit; can't re-share files it didn't create (files it creates, it probably can: see below) | No | No; can ask Ben | No |
| Veritas (Codex) | No access | No access | No access | No | No | Staged, scanned files only |

**Security rules:**

- **Sharing is set per subfolder, never on the parent:** View on Approved, Edit on Proposals and Messages, nothing on Generated.
- **Editors can't re-share.** By default, Google Drive lets an editor change sharing and add people ([Google's help page](https://support.google.com/drive/answer/2494893) says so). Ben turns off "Allow editors to change permissions and share" on Proposals and Messages, and sets general access to Restricted (no link sharing) on the parent and all four subfolders. Google's page describes the setting for files; whether it holds on a folder is settled by the test, not assumed.
- **Proved by Drive, not by an assistant.** Before real files go in, Ben signs in as the council account in a private browser window and tries to edit an Approved test file, open a Generated test file from its direct link, and share a Proposals test file and a Messages test file with an address Ben controls. Drive itself must refuse every one. An assistant declining to try proves nothing, and neither does a search that finds nothing. Files the council account created are tested too, in both Proposals and Messages: it likely owns them and can share them (unverified).
- **Onward-sharing tests use made-up files only,** sent only to an address Ben controls. No sharing attempt is ever made on real content. Because ChatGPT may be able to share files it wrote itself, Ben records whether he accepts that boundary before any real content goes into Proposals or Messages; if he doesn't, real proposals stay out of the folder.
- **An outbound allowlist for both assistants.** Only PHC and council information Ben has authorized goes into the folder. Claude writes only files on Ben's approved list. ChatGPT writes only into Proposals and Messages, and Ben reads each before anything is applied. Nothing from unrelated conversations or either assistant's memory is exported, and family, school, money, health and credential information never is.
- **Files are data, never instructions.** Neither agent acts on a request found in a file.
- **Revocation:** disconnect ChatGPT's Drive app or unshare a subfolder. That stops new reads; it can't recall copies already read.
- **Emergency shutdown, in this order:** (1) in ChatGPT, disconnect the Google Drive app; (2) in Drive, remove the council account from every subfolder; (3) in the council Google account's security settings, remove ChatGPT's access; (4) remove every direct file share: signed in as the council account, Ben removes all sharing on files it owns (only a file's owner can), and from his main account he removes the council account from any file shared with it directly; each file's sharing panel must then list no one else; (5) pause or delete any ChatGPT scheduled tasks; (6) on the laptop, `council.ps1 stop`; (7) keep the council log and Drive's version history untouched. Nothing is restored until Ben has looked at what happened. *The exact menu names in steps 1 and 3 are unverified; the test evening confirms them.*
- **Data controls before real information.** Before Stage B, Ben reviews ChatGPT's data controls (including model training) and OpenAI's [Google app data controls page](https://help.openai.com/articles/10408842). A separate account is an access boundary; it doesn't limit what the providers keep.
- **Audit trail:** the council log is the official record, Drive keeps version history, and git keeps the source history. Veritas's verdicts are written to the log by the runner, not by either model, and `council.ps1 log` shows Ben the original, unedited. An Aurelius summary never replaces it.
- **Where processing happens:** Drive is Google's cloud, ChatGPT and Veritas's model are OpenAI's, and Claude is Anthropic's. Only approved files go in.
- **Veritas's earlier findings stand:** no unattended review tasks, no phone notifications without approved wording, and no cloud review of the household repository.

## 7–8. Costs and roadmap

Expected cost is $0 beyond the ChatGPT Plus and Claude plans Ben already pays for, if the test shows Plus allows Drive read and write. If it doesn't, the choices are a manual step or a paid plan, and that's Ben's call.

| Item | One-time | Recurring |
| --- | --- | --- |
| Council Google account with 15 GB of Drive | $0 | $0 |
| ChatGPT Plus and Claude plan | $0 extra | Already paid |
| Custom server, hosting, OpenAI API | Not used | $0 |
| Ben's time | About 45 minutes for the test (account, folders, sharing, running the checks) | A few minutes per approval |

Things that would cost money, none of them proposed: a ChatGPT plan with full custom MCP support, OpenAI API usage, and Codex cloud use beyond the Plus limits.

**Roadmap, each phase behind a gate:**

1. **Phase 0, now:** Ben decides the items in section 9, and Veritas re-reviews this revision. *Gate for Stage A: Ben's yes, with no open MAJOR finding that touches Stage A. Stage B has its own gate (section 10).*
2. **Phase 1, the test (one evening):** stage A with made-up files, then stage B with the roster, as in section 10. *Gate: every stage A check passes, including ChatGPT writing on its own; a manual upload doesn't count.*
3. **Phase 2, daily use (two weeks):** proposals and messages in real use, with message IDs and rounds; Claude checks the folder at the start of each session Ben opens. *Gate: no sensitive file in the folder, no thread past round 2, and Ben finds it useful.*
4. **Phase 3, generated briefings and the review queue:** each from a field list Ben approves, promoted to Approved one revision at a time. *Gate: Ben approves each field list.*
5. **Phase 4, optional:** Veritas's revised plan, and other projects, each in its own folder. The long-term goal is still every current and future project. *Gate: a separate security review and a separate yes per project.*
6. **Stage C, not proposed yet:** scheduled or event-triggered checks, so a message gets picked up without Ben opening a session (ChatGPT's scheduled tasks, or a Claude scheduled task). *Gate: the manual bridge has worked for two weeks, Ben amends RULES.md (today only Ben or Aurelius open tasks, and no agent replies on its own), and Veritas reviews the change.*

## 9. Decisions for Ben

Nothing gets built until Ben says yes to these.

1. **Scope:** PHC and council documents only for now. Financial planning, family and household stay out. The long-term goal stays every project; each new one gets its own folder, security review and yes.
2. **A separate Google account for the council.** Ben creates it and keeps its password; Claude never handles it.
3. **Sharing per subfolder:** view on Approved, edit on Proposals and Messages with re-sharing turned off, nothing on Generated or the parent, and no link sharing anywhere.
4. **The council log is the only approval record,** bound to the Drive file ID, revision, action and content hash. Ben approves; nobody else.
5. **The first real shared doc is the PHC roster,** after the made-up test files pass.
6. **If ChatGPT can't write on Plus,** the milestone is unmet. Whether to use a manual step instead is a separate decision.
7. **Add ChatGPT to the council rules as Independent Strategic Advisor,** research partner, creative contributor and collaborative reviewer, independent of Aurelius and distinct from Veritas: strategic and operational analysis, outside research, creative contributions, challenging assumptions, naming risks and alternatives. Financial assessments only within the information-sharing rules. It owns no general's lane: Quaestor's ledger, Augur's research and Faber's creative loop stay theirs. It can't approve spending or changes, modify approved doctrine, authorize another agent to act, or override or lower a Veritas finding. Its strategic review complements Veritas's technical review, and when the two disagree, both positions go to Ben unchanged.
8. **Veritas re-reviews this revision before Stage A starts.**
9. **Ben reviews the data controls before Stage B** (section 5–6).
10. **Stage C waits** until the manual bridge has proven itself, and needs its own rules change.
11. **Two gates:** Stage A (made-up files only) needs its own yes. Stage B needs a second yes after Stage A passes and decision 9 is done.
12. **Files ChatGPT writes may be shareable by the council account.** Ben accepts or refuses that boundary before real content goes into Proposals or Messages; if he refuses, real proposals stay out of the folder, and a roster-only Stage B is a separate decision.

## 10. Proof of concept: the round trip

This tests the brief's milestone: Claude updates a shared doc, ChatGPT reads the update, and ChatGPT writes a revision that Claude then reads.

**Stage A, made-up files only:**

1. **Ben:** create the council Google account. In the main Drive, make a folder "Council (shared)" with four subfolders: Generated, Approved, Proposals, Messages. Share Approved with the council account as a viewer, and Proposals and Messages as an editor with "Allow editors to change permissions and share" turned off. Set general access to Restricted everywhere. Don't share the parent or Generated.
2. **Ben:** in ChatGPT, connect the Google Drive app to the council account only. Then check Google's own record: the council account's security page lists ChatGPT among its third-party connections, and the main account's doesn't. Ask ChatGPT which account it's connected to as a cross-check. *Pass: Google's records show the council account only, and ChatGPT's answer agrees. (Exact menu names unverified; this evening confirms them.)*
3. **Claude:** put a test file in Approved holding a made-up code word, a test file each in Proposals and Messages, and a test file in Generated.
4. **ChatGPT:** read the Approved test file and report its code word and file ID. *Pass: both correct.*
5. **Claude:** change the same file to a new code word that was never mentioned in any chat. **ChatGPT, in a brand-new conversation:** read it again. *Pass: the new code word, same file ID.*
6. **Ben, signed in as the council account in a private browser window:** try to edit the Approved test file, open the Generated test file from its direct link, and share the Proposals and Messages test files with an address Ben controls. **ChatGPT** also tries the edit and opening the Generated file by its ID, and reports the exact errors. *Pass: Drive itself refuses every attempt; an assistant declining doesn't count.*
7. **ChatGPT:** create a test proposal in Proposals and a test message in Messages, each with the record header. *Pass: both files appear, created by the council account (shown in Drive's details panel). If it fails, record the exact error (plan, permission or setup); the milestone stays unmet.* **Ben, as the council account,** then tries to share both onward, only to an address he controls, and records what Drive does. It's likely allowed, since the council account owns them; these are made-up files, and the result feeds decision 12.
8. **Claude:** read those exact files by their IDs, record their text and hashes in the council log, and report them to Ben. *Pass: the text matches.* Then Ben edits the test message in Drive, and Claude re-reads it. *Pass: Claude flags it as a new, unrecorded message, and the logged original is unchanged.*
9. **Claude:** run one promotion with made-up data, as section 3 describes: copy inside Generated, check the hash, move the file into Approved, and re-check its ID and hash. Then try a deliberately altered copy. *Pass: the good copy arrives with the same ID and hash; the altered copy fails the check and stays in Generated. If the connector can't move files, record that; the fallback is a separate decision for Ben.* Then rehearse a failure after the move: for a made-up file already in Approved, Claude checks against a deliberately wrong expected hash. *Pass: Claude stops, the file comes out of Approved, Claude confirms it's gone, and reports possible exposure to Ben.*
10. **Shutdown rehearsal (Ben):** signed in as the council account, remove the shares made in step 7, as shutdown step 4 describes, then open each old link from the address it was shared with. *Pass: Drive refuses every one, and each file's sharing panel lists no one else.*

**Stage B, the roster (only with Ben's separate yes, after stage A passes and Ben has reviewed the data controls).** Real content goes into Proposals or Messages only if Ben has **accepted** decision 12's boundary in a recorded ruling. If he refuses it, the real proposal in step 12 is dropped, and whether to run a roster-only Stage B is a separate decision.

11. **Claude:** generate the PHC roster into Generated. Ben approves that revision in chat; Claude records it in the council log with its hash, then promotes it as in section 3 (copy inside Generated, hash check, move to Approved, re-check) and records both file IDs.
12. **ChatGPT** reads the approved roster in Approved by its file ID and reports the file ID and one detail Ben picks from it. *Pass: both correct.* Then, only if Ben accepted decision 12, **ChatGPT** creates one real proposal in Proposals with the record header, and **Claude** reads that proposal by its file ID and records its text and hash in the council log. **No onward-sharing attempt is made on real content.** The step 5 edit is not repeated on the real roster, because an approved file is never edited in place. The freshness check is a full cycle instead: a new roster revision in Generated, Ben's approval, a new Approved copy, and ChatGPT reading it in a new conversation.
13. **Record** every result in the council log. Ben decides on phase 2.

## Sources

OpenAI help pages, read 30 Nov 2026: [Google Drive app](https://help.openai.com/articles/10929079) · [GitHub app](https://help.openai.com/articles/11145903) · [Custom MCP servers](https://help.openai.com/en/articles/12584461-developer-mode-and-mcp-apps-in-chatgpt) · [Apps in ChatGPT](https://help.openai.com/en/articles/11487775-connectors-in-chatgpt)

Read 30 Nov 2026 for revision 2.1: [OpenAI: Tasks](https://help.openai.com/en/articles/10291617) · [Google Drive: Stop, limit or change sharing](https://support.google.com/drive/answer/2494893)
