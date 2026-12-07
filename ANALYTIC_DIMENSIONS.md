# Analytic Dimensions

## Requirement

Every journal line supports up to **ten independent analytical dimensions**, configurable per organization, without
schema changes when a dimension is added. Dimensions are relational, not a JSON-only field.

## Tables

- `analysis_dimensions` — slot 1..10, code, name, type, active/required
- `analysis_dimension_values` — code, name, parent, active, metadata
- `analysis_assignments` — one row per dimension per journal line
- `payroll_component_analysis_rules` — component-level allocations/overrides
- `employee_analysis_allocations` — employee split allocations
- `journal_lines` — amount, account, source and allocation percentage

Unique constraints:

- one dimension per slot per organization
- one value code per dimension
- one assignment per dimension per journal line

## Default configuration

| Slot | Default type | Example |
|---|---|---|
| 01 | Legal entity | Acme Ghana Ltd |
| 02 | Branch | Accra, Kumasi |
| 03 | Department | Finance, Operations |
| 04 | Cost centre | CC-FIN, CC-OPS |
| 05 | Project | PRJ-001, PRJ-002 |
| 06 | Employee | EMP001 |
| 07 | Position | FIN-MGR |
| 08 | Payroll group | MONTHLY |
| 09 | Business unit | Residential, Commercial |
| 10 | Custom | Management, Support |

Each organization can rename, deactivate or repurpose slots and values. Required dimensions cause journal
generation to fail loudly if a value cannot be resolved.

## Resolution order

For each journal line:

1. **Component analysis rule** for the earning/deduction type, if configured.
2. **Employee allocation** for that dimension.
3. **Employee master data** (legal entity, branch, department, cost centre, employee number, position, payroll
   group, business unit).
4. Custom dimensions usually require an employee or component allocation.
5. Missing values are skipped unless the dimension is marked required.

Employee dimension values are created lazily from the employee number so the corporate employee population does
not need pre-seeding.

## Split allocations

An employee can be allocated to a project or cost centre in percentages. Example: 40% Project A, 60% Project B.

The journal builder:

1. detects multiple allocation rows for a dimension,
2. verifies the percentages total 100 (±0.01),
3. allocates the line amount with exact remainder handling so the split sums to the original amount,
4. creates one journal line per split with `allocation_percentage` and `allocation_group`,
5. attaches the full ten-dimension assignment set to each split line, overriding the split dimension value.

This preserves balanced double entry and makes project/cost reports reconcile to the ledger.

## Reporting

`GET /reports/cost-by-dimension?analysis_dimension_id=` aggregates posted expense journal lines by dimension value.
The response includes code, name, amount and total. Additional dimensions can be filtered with the same pattern.

`GET /reports/drilldown` returns journal lines with their assignments for a selected account, employee or journal.

The demo seed includes the ten dimensions and values for branches, departments, cost centres, projects, payroll
group and custom categories. Tests verify:

- ten active dimensions
- at least six assignments on every seeded payroll line
- 40/60 split produces exactly two lines whose amounts sum to the original basic salary
- percentages total 100 before a split is accepted

## Adding a dimension

1. Create the `analysis_dimensions` slot (or reactivate one).
2. Add `analysis_dimension_values`.
3. Optionally create employee/component allocation rules.
4. Future journals inherit it automatically; historical journals retain their original assignments.

No table alteration is required because assignments are normalized.
