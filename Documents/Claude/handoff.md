# Handoff — 2026-12-25
Was doing: Sean merged claude/2026-12-24-kit-add into main (9985b1b); the records were updated after it.
Branch: claude/2026-12-25-after-merge, from the merged main, pushed; it holds only records so far, so no merge request. The next work goes on it.
Files touched (uncommitted): none
Running now: nothing
Next step: Sean does T001 and T002; Claude changes what Sean dislikes, and takes the "DRAFT" lines out of the demos. Then the release (W011), as Q005 is answered.
Open questions: Q005 (when to release)
Waiting on the user: T001 (parking-lot tool), T002 (demos), Q005. HandTrace: REQ_GetUserInputPath_W001.
Review page: Documents/Documentation_GetUserInputPath_review_2026_12_25.md
Gotchas found this session: never `gca` in this repo's functions (B005). In hidden runs MATLAB warns that `uiwait` is not supported; it still waits, and the tests work.
Test results 2026-12-25, hidden, R2025b, on the merged code: main tool 30 of 30, updateDrawing 53 of 53, parking lot 22 of 22, demoPanels 59 of 59, demoMenu 27 of 27, demoIcon 15 of 15.
Not checked: Claude has seen nothing on a screen. When the merge was made, the repo's own Utilities/ still held the older libraries; the next run of the demo updates them.
Commit message ready: none
Context not carried over: the runs are started by the `claudeRun_` files in Claude's work folder, `scratch`; `claudeRun_demos` plays the demos and makes their pictures.
