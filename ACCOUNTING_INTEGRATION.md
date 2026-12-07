# Accounting Integration

## Objective

Every finalized payroll becomes a balanced double-entry journal with auditable source links and up to ten analytic
dimensions per line. The system never exports a single “total salary” figure as its accounting integration.

## Chart of accounts

`accounts` is organization-scoped, hierarchical, and supports group vs postable accounts, type and normal balance.
The demo seed provides:

```
1000 Assets
  1100 Current Assets
    1110 Bank
    1130 Staff Receivables
    1140 Staff Loan Receivables
2000 Liabilities
  2100 Current Liabilities
    2110 PAYE Payable
    2120 SSNIT Employee Payable
    2130 SSNIT Employer Payable
    2140 Tier 2 Pension Payable
    2150 Third Tier Pension Payable
    2160 Net Salaries Payable
    2170 Staff Loan Deductions Payable
    2180 Other Payroll Deductions Payable
3000 Equity / 3100 Retained Earnings
4000 Income / 4100 Payroll Recoveries
5000 Expenses
  5100 Basic Salary Expense
  5200 Allowance Expense
  5300 Transport Allowance Expense
  5400 Overtime Expense
  5500 Bonus Expense
  5600 Employer Pension Expense
  5700 Medical Benefits Expense
  5800 Other Staff Benefits Expense
  5999 Payroll Rounding / Control
```

## Account resolution order

For each payroll line, `AccountResolver` resolves the account in this order:

1. Explicit account on the earning/deduction type.
2. `payroll_account_mappings` matching organization, component type/id, payroll group and employee category, ordered
   by specificity and priority.
3. Type-specific default code (overtime → 5400, bonus → 5500, deduction → 2180, etc.).
4. Control account defaults: PAYE 2110, employee SSNIT 2120, employer SSNIT 2130, tier 2 2140, tier 3 2150, net pay
   2160, loans 1140.
5. A final active postable account fallback prevents silent line loss; missing chart configuration raises an error.

## Journal construction

For each employee result:

**Debits**

- Each earning line to its expense account (basic, allowances, overtime, bonus, commission, arrears).
- Employer pension to 5600.

**Credits**

- PAYE to 2110.
- Employee tier 1 to 2120, tier 2 to 2140, tier 3 to 2150.
- Employer tier 1 to 2130 (and employer tier 2 to 2140 when applicable).
- Each non-statutory deduction to its configured liability/deduction account (2180 by default).
- Loan repayments to 1140 Staff Loan Receivables.
- Net pay to 2160 Net Salaries Payable.

This yields:

`debits = gross earnings + employer pension`

`credits = PAYE + employee pension + employer pension + other deductions + net pay`

Because `net pay = gross − PAYE − employee pension − other deductions`, the journal balances.

If statutory deductions exceed gross and net is floored at zero, a balancing line is posted to 5999 and flagged in
the line metadata, rather than allowing an unbalanced journal.

## Example

Employee: basic 5,000; allowance 1,000; employee pension 275; PAYE 600; other deductions 125; net 5,000;
employer pension 650.

| Account | Debit | Credit |
|---|---:|---:|
| Basic salary expense | 5,000.00 | |
| Allowance expense | 1,000.00 | |
| Employer pension expense | 650.00 | |
| Employee pension payable | | 275.00 |
| PAYE payable | | 600.00 |
| Other deductions payable | | 125.00 |
| Employer pension payable | | 650.00 |
| Net salaries payable | | 5,000.00 |
| **Total** | **6,650.00** | **6,650.00** |

## Source traceability

Each `journal_lines` row can reference:

- `journal_id`
- `employee_id`
- `payroll_run_employee_id`
- `payroll_earning_id` or `payroll_deduction_id`
- account and description
- allocation percentage and allocation group for split analytics

This supports drill-down from a summary report to a journal line, employee, payslip and original payroll input.

## Posting and reversal

- `JournalService::post` verifies debits equal credits and that the accounting period is not locked/closed.
- Posting stamps `posted_by` / `posted_at` and makes the journal immutable.
- `JournalService::reverse` creates a new posted journal with swapped debit/credit lines and copies every analytic
  assignment; the original is marked `reversed` and linked via `reversed_by_id`.
- Payroll posting is transactional: journal build, posting, loan application, payslip publication and run lock.
- Duplicate posting is blocked by a row lock and an existence check for a posted journal from the same run.

## Payroll lifecycle accounting

| Status | Accounting effect |
|---|---|
| draft/calculated | No journal |
| approved | Payslips generated, journal may be generated as draft |
| posted | Journal posted; loan balances reduced; payslips published; run locked |
| paid | Set only after separate payment confirmation |
| reversed | Reversing journal posted; loan principal restored; run marked reversed |

Bank file export does **not** mark payroll paid. `POST /payment-batches/{id}/confirm` records the actual payment
outcome.

## Reconciliation

- `GET /accounting/trial-balance`
- `GET /reports/payroll-register`
- `GET /reports/paye-schedule`
- `GET /reports/ssnit-schedule`
- `GET /reports/drilldown`
- `GET /accounting/ledger`

Tests assert journal balance, post/reverse symmetry, loan application and duplicate-posting prevention.
