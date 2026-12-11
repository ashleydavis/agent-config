# README rules

These rules apply when writing or changing a `README.md`.

Also read and follow [documentation.md](documentation.md), which covers all docs.

- A README is written for someone who has to use, change or deploy the thing and does not know it yet. It starts with the thing's name, then at most three lines before the first heading, in simple words with no jargon: what the thing is, the one fact everything else follows from and, when it creates or owns resources, what those are. A reader who stops there still knows whether they are in the right place. It never opens with history ("this was extracted from") or status ("this is a work in progress"), because those tell the reader nothing about what to do and go stale. After that comes what the reader needs to work with it: how to identify the part they are changing, which file configures it, and how to run, test and deploy it. Design reasons go in a design doc and step-by-step procedures go in a runbook, linked from the README, so the README stays short enough to scan before starting work.
- Every README says how to run the thing's tests, so anyone changing it can check the change without asking how.
- When a project is too big for one README to cover, the README links to its most important docs and each of those links to the docs nested under it. The README stays short, and a reader follows only the path they need.
- A product's README is written for its customers first, because they are its main readers: how to install it, then a quickstart covering the basics of using it, then links to the development, testing, deployment and other docs that engineers and maintainers need.
- Give the project's layout as an ASCII tree, so a newcomer can see where things live before opening any directory. When the README holds everything, as an engineer-focused README does, the tree goes in the README. When the README is user-focused and the development docs are separate, the tree goes in a `layout.md` beside those docs, linked from the README. Show only the most important directories and files, because a detailed tree goes stale every time a file is added. Give each entry a column describing it in one simple, clear sentence with minimal jargon, starting with a capital letter and ending with a full stop.
- Write the README sections of a project that engineers change and deploy, such as infrastructure, in this order, leaving out any that do not apply:
  1. The name.
  2. What the project is, in one or two sentences, including the one fact everything else follows from (for example "there is one distribution per Terraform state").
  3. What it creates or owns, so a reader can tell whether their problem lives there at all.
  4. Risk, for a project that is deployed to production: what it can affect there and how risky changing it is, so people and agents know how careful to be before they change anything.
  5. How to identify the part being changed, and where its configuration lives.
  6. Workflows.
  7. Secrets and environment variables.
  8. Running it locally.
  9. Testing.
  10. Links to related docs.

  Identification comes before workflows because every workflow takes those values as input. Running locally comes near the end because it is the least common path and the one most dangerous to use by accident.
