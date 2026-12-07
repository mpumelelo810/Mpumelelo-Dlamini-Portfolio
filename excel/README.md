# Excel workbook plan

**Status: workbook specification; the actual .xlsx file has not yet been generated.**

## Proposed worksheets

1. **Read Me** — purpose, refresh instructions, definitions and limitations.
2. **Employer Register** — synthetic employer code, sector, status and registration date.
3. **Payroll Declarations** — employer, period, payroll total, employee count and submission date.
4. **Returns** — declared amount, return status and submission date.
5. **Payments** — payment date, reference, amount, employer and allocation period/status.
6. **Reconciliation** — expected, declared, paid, variance and outstanding amount.
7. **Exceptions** — missing return, possible underdeclaration, outstanding balance and data-quality flags.
8. **Review Log** — case owner, evidence, action, outcome and closure date.
9. **Management Summary** — period KPIs, trends and outstanding follow-up.

## Suggested controls

- Convert input ranges to Excel Tables.
- Use data validation for employer codes, periods, statuses and case priorities.
- Use Power Query to import approved SQL views where available.
- Use formulas or Power Query for calculations, not manually retyped totals.
- Highlight missing or unmatched values without automatically deleting them.
- Include a “last refreshed” timestamp and reporting cut-off date.
- Protect formula cells while leaving intended input cells editable.

The workbook should be checked against SQL totals using a small set of independently calculated test cases.
