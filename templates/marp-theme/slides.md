---
marp: true
theme: talk-dark
paginate: true
size: 16:9
html: true
footer: Example deck
style: |
  section { color-scheme: dark; }
  section:not(.title):not(.close) { display: flex; flex-direction: column; justify-content: flex-start; padding: 40px 48px 48px; }
  section.dense:not(.title):not(.close) { padding: 40px 56px 48px; }
  section:not(.title):not(.close) > h1 { font-size: 26px; font-weight: 600; letter-spacing: -0.02em; line-height: 1.25; margin: 0 0 0.45em; }
  section:not(.title):not(.close) > h1 + * { margin-top: auto; }
  section:not(.title):not(.close) > :nth-last-child(1 of :not(header, footer)) { margin-bottom: auto; }
  section:not(.title):not(.close) > p:has(> img) { flex: 1 1 0; min-height: 0; display: flex; align-items: center; justify-content: center; margin: 0; }
  section img { display: block; margin: 0 auto; width: 100%; height: 100%; max-height: 100%; object-fit: contain; }
  table { font-size: 22px; margin: 0 auto; }
  th, td { background: var(--surface); padding: 6px 10px; }
  pre { font-size: 18px; }
  .small { font-size: 20px; color: var(--mid-grey); }
---

<!-- _class: title -->
<!-- _paginate: false -->
<!-- _footer: "" -->

# 1. Example deck

The talk-dark theme: title slide, diagram, bullets, table and code

---

<!-- _class: close -->
<!-- _paginate: false -->
<!-- _footer: "" -->

# 2. A section slide

- A short list of what the section covers
- Kept to a few words each

---

# 3. A diagram slide

![](diagrams/example.svg)

<!--
Speaker notes go in an HTML comment under the slide. Press p in slides.html for presenter view.

The diagram is Mermaid: diagrams/example.mmd, rendered to diagrams/example.svg with bun run diagrams. Colour each kind of box with classDef and each arrow with linkStyle, as in example.mmd.
-->

---

# 4. A bullet slide

- One idea per bullet
- Detail goes in the speaker notes
- <span class="small">Smaller grey text with class="small"</span>

---

<!-- _class: dense -->

# 5. A table slide

| Thing | What it does |
| --- | --- |
| theme.css | The talk-dark theme: Outfit font, dark colours with a red accent |
| Front matter style block | Title size, diagram sizing, table and code sizes |
| mermaid-config.json | Diagram colours, flat boxes and curved arrows |

---

# 6. A code slide

```yaml
name: example-service
replicas: 2
cpu: "1"
memory: 4Gi
```

---

<!-- _class: close -->
<!-- _paginate: false -->
<!-- _footer: "" -->

# 7. Questions
