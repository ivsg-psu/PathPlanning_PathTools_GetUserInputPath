# README_IMAGES.md

IVSG template: README_IMAGES v1.2 (2026-12-16)

This folder keeps the images that the README and the Markdown documents in `Documents/` use. Scratch pictures, review pictures and test output do not go here.

Name each image after where it is used, never after a work item:

- **For a document:** `<DocTopic>_<what>.png`, where `<DocTopic>` is the document's name without `Documentation_GetUserInputPath_`. Example: `DemoExplanation_editPath_lastPanel.png`.
- **For the README:** after the function or the mode it shows, for example `path_mode.png`.

Link an image by a relative path, for example `../Images/DemoExplanation_editPath_lastPanel.png`. To rename one, use `git mv` and update every link in the same commit. Every file must stay under 20 MB.
