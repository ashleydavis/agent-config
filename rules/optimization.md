# Optimization rules

These rules apply when making code faster or making it use fewer resources.

- Make one optimisation per change. Measure its time and its test coverage against the commit before it. Revert it when it is slower or lowers coverage.
- Never make code faster by doing less of its work, such as sampling the input or capping how much it handles.
