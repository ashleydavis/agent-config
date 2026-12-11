# Talk diagram rules

These rules apply when drawing or changing a diagram for a talk's slides.

Also read and follow [talks.md](talks.md), which covers talks and slides, and [diagrams.md](diagrams.md), which covers all diagrams.

- Render each Mermaid diagram to SVG ahead of time and have the slides use the SVG, because the standard Marp tools do not render Mermaid. Re-render after every change to a diagram's source, so the slides never show an old version.
- Add a version to each diagram link in the slides, such as `diagrams/deploy.svg?v=3f9a1c2b`, where the version is the start of the SVG file's SHA-256 hash. Update it with a script that runs after every render and after any hand edit to an SVG. The VS Code Marp preview keeps showing an image it has loaded until the link changes, so without the version an updated diagram keeps showing the old picture.
