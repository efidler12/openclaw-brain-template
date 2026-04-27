# Schema Quality Guide

For: JSON schemas, config templates, data structure definitions, API contracts, structured payloads.

## Rules

1. **Don't call it a schema if it isn't one.** A `.json` file with example values is a *template*, not a schema. A real schema has `$schema`, `type`, `properties`, validation rules. Pick one and label it correctly.
2. **No placeholder slop in the output.** No `["array"]`, no `"string"` as a value, no `{insert here}`. If it's a template, use realistic example values. If it's a schema, use proper type definitions.
3. **Required fields explicit.** Every object declares which fields are required. Optional fields documented as such.
4. **Enumerate where possible.** If a field has a finite set of valid values (e.g. status, type), use enum. Free-form strings invite typos.
5. **Validate against real usage.** Before shipping a schema, check at least one real instance the system will produce. Schemas designed in isolation always miss fields.
6. **Versioning.** Include `version` or `schema_version` from day one. v2 is much harder if v1 isn't versioned.
7. **Descriptions on every property.** What is it, what valid values look like, why it exists.

## Checklist

- [ ] Labeled correctly (schema vs template vs example)?
- [ ] If schema: has `$schema`, `type`, validation rules?
- [ ] If template: uses realistic example values, not type-name placeholders?
- [ ] Required vs optional fields explicit?
- [ ] Finite-value fields use enum, not free-form string?
- [ ] Validated against at least one real instance?
- [ ] Has a version field?
- [ ] Every property has a description?
- [ ] No nonsense placeholder values like `["array"]` or `"string"` as a value?

## Example

**Bad:**
```json
{ "tools": ["array"], "trigger": "string" }
```
**Why:** Mixes template and schema styles. `["array"]` is meaningless. No enum for trigger.

**Better (template):**
```json
{ "tools": ["web_search", "write_files"], "trigger": "cron" }
```
**Better (schema):**
```json
{
  "tools": { "type": "array", "items": { "type": "string", "enum": ["web_search", "write_files", "read_only"] } },
  "trigger": { "type": "string", "enum": ["cron", "webhook", "manual", "event"] }
}
```
