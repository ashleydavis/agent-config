# Screenshot rules

These rules apply when taking screenshots of an app's user interface, for a test or for a doc.

- Screenshots serve two purposes: testing an app (drive it and check what it displays) and documentation.
- Take screenshots with a script that drives the running app. Return fixed test data for its HTTP requests to outside services, so every screenshot uses test data in place of a real account.
- Draw numbers, arrows and labels from a data file.
- Keep the script and its data file in the repo, so one command retakes and relabels every screenshot.
- Never edit a screenshot in an image editor or any other tool. Change the script or the data file and retake it.
- Start from `~/agent-skills/scripts/screenshots`.
- Look at each screenshot after taking it, before relying on it or handing it over.
