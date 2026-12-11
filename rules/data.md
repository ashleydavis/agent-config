# Data file rules

These rules apply when a project keeps data in files that people edit, such as YAML or JSON for each customer or service.

Also read and follow [coding.md](coding.md).

- When a project keeps its data in files people edit, such as YAML or JSON for each customer or service, write a schema for those files and check every file against it in CI. Choose the kind of schema to suit the project:
    - **JSON Schema** when the files are read by tools other than the project's own TypeScript, such as Terraform, shell scripts or editors. Check it with a validator such as `ajv-cli` or `check-jsonschema`, and point editors at it so people see mistakes as they type.
    - **Zod** when the files are read by the project's TypeScript code. The code then checks the data and gets its types from the same schema.
- The schema sets each field's type, the required fields and the allowed values, and rejects keys it doesn't know, so a misspelled key is caught. Without a schema, a missing field or a misspelled key passes review and shows up later as a broken deploy.
