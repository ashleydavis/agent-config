# Diagram rules

These rules apply when drawing or changing a diagram.

Also read and follow [documentation.md](documentation.md), which covers all docs. For a diagram in a talk's slides, also read [talks-diagrams.md](talks-diagrams.md).

- Draw diagrams in Mermaid, written as text, inline in a fenced `mermaid` block in the markdown doc. This is the default, because GitHub and most editors render it there, and text can be edited and reviewed in a diff.
- When the human asks for SVG or PNG images, for example to publish a doc somewhere that does not render Mermaid, move each diagram into its own `.mmd` file and add a script that renders every `.mmd` file to SVG or PNG. Keep both the `.mmd` files and the images in the repo, so a diagram can still be edited and rebuilt with one command.
- To render the Mermaid diagrams in a markdown doc to PNG or SVG, run the `/diagrams:render` command (`~/agent-skills/commands/diagrams/render.md`), which uses `~/agent-skills/scripts/render-mermaid-diagrams.sh`.
- When a slide deck or preview shows rendered diagram images (for example the VS Code Marp preview), add a version to each image link that changes when the image does, such as `diagram.svg?v=<first 8 characters of the file's sha256>`, and update it with a script each time the diagrams are rendered. The preview caches images by link, so without it a changed diagram does not show.
- When the human asks for SVG as the source of a diagram, for example to get around something Mermaid cannot draw, the SVG file is the source and is edited directly.
- Do not use tricks such as invisible nodes to change how Mermaid lays out a diagram, for example to draw an arrow that points at nothing. A reader sees the result as a rendering bug, and the next person to edit the source cannot tell what the hidden node is for.
- After drawing or changing a diagram, render it and look at the result before handing it over. Mermaid does not always lay a diagram out the way its source suggests, so the source alone does not show whether the diagram reads correctly.
- When a change removes the last reference to a diagram, delete the diagram's source and its rendered images in the same change. Otherwise they stay in the repo looking current, and the next reader cannot tell whether anything still uses them.
- Never edit a rendered diagram image. Change its source and render it again, because an edited image no longer matches its source and the next render loses the edit. Name each rendered file after its source file and diagram, so it can be traced back and rebuilt.
- When publishing a page to a wiki such as Confluence, where the agent cannot attach images, put a placeholder that cannot be missed, such as `[DIAGRAM: diagrams/flow.png]`, where each image goes. Then list each placeholder with its file in the handover, because a placeholder no one notices leaves the page without its diagram.
