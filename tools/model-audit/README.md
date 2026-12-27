# model-audit

The logic layer of the [model and policy audit](../../AUDIT.md): checks process models and policies for the defects a
structure check cannot see. Plain Node (22 or later), no dependencies.

```bash
node tools/model-audit/audit.mjs                     # processes/ and policies/
node tools/model-audit/audit.mjs <file-or-folder>... # any models (.bpmn) and policies (.rules)
node tools/model-audit/audit.mjs --json              # the findings as JSON
node --test tools/model-audit/*.test.mjs             # its tests
```

Beside each model it reads `<name>.feature` (its tests) and `<name>.md` (its page, and the findings accepted in its
front matter, `audit-accepted`). Policies are read from `policies/`, or `--policies <folder>`. When a built
bpmn-server is beside the catalog (or `--engine <checkout>`), its `verify` runs first and its findings are listed as
`S:<code>`. It exits 1 when an error is found.

The checks (M1–M13, P1–P5) are described in [AUDIT.md](../../AUDIT.md). A check that is wrong about a model is
fixed here, with a test, not accepted in the model.
