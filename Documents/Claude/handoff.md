# Handoff — 2026-12-25
Was doing: the unattended work of D007: RepoCensus' answer checked, template v1.10, four draft demos, one more bug found and fixed (B005). All of it is finished.
Branch: claude/2026-12-24-kit-add, pushed. NO merge request until Sean is back (D007); the merge message is in Claude's last message of 2026-12-25. Commits: see git log.
Files touched (uncommitted): none
Running now: nothing
Next step: Sean does T001 and T002, then one merge of the whole branch (W009). Claude changes what Sean dislikes, and takes out the "DRAFT" lines.
Open questions: none
Waiting on the user: T001 (parking-lot tool), T002 (demos), W009 (merge). HandTrace: REQ_GetUserInputPath_W001.
Review page: Documents/Documentation_GetUserInputPath_review_2026_12_25.md
Gotchas found this session: never `gca` in this repo's functions (B005). In hidden runs MATLAB warns that `uiwait` is not supported; it still waits, and the tests work.
Test results 2026-12-25, hidden, R2025b: main tool 30 of 30, updateDrawing 53 of 53, parking lot 22 of 22, demoPanels 59 of 59, demoMenu 27 of 27, demoIcon 15 of 15.
Not checked: nothing was seen on a screen. The repo's own Utilities/ still holds the older libraries; the next run of the demo updates them.
Commit message ready: none
Context not carried over: the runs are started by the `claudeRun_` files in Claude's work folder, `scratch`; `claudeRun_demos` plays the demos and makes their pictures.
