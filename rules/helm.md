# Helm rules

These rules apply when writing, changing or deploying Helm charts and their values.

Also read and follow [kubernetes.md](kubernetes.md).

- When a Helm chart comes from someone else, change it only through its values file, never by editing its templates. A chart with edited templates can't be upgraded to a new version without carrying the edits across, and the edits are easy to lose. When a value you need isn't exposed, keep your own config in separate files that the chart's templates read, or raise it with the chart's owners.
- Before deploying a Helm chart change, render it with `helm template`, using the same values files the deploy uses, and read the rendered output for what changed. Check any config the chart builds, such as a ConfigMap, with that tool's own validator. Helm values pass through templates, so a value can end up somewhere other than expected, or not at all, and only the rendered output shows what will be deployed.
