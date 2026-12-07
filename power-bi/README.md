# Power BI dashboard plan

**Status: design specification only; no .pbix file has been built yet.**

## Proposed report pages

1. **Compliance overview**
   - Active employers in scope
   - Returns received / missing
   - Total declared, paid and outstanding
   - Potential underdeclaration count
   - Monthly trend for outstanding balances and return timeliness

2. **Employer risk profile**
   - Employer-level reconciliation history
   - Outstanding amount and ageing
   - Repeat exceptions by type
   - Review status and last follow-up

3. **Contribution reconciliation**
   - Payroll base, expected amount, declared amount and allocated payments
   - Variances by employer and contribution period
   - Unallocated payment queue

4. **Inspection and follow-up queue**
   - Open cases by priority, age and status
   - Case owner, action and outcome
   - Filters for sector and period

## Suggested measures

Use the SQL reporting views as the initial data source. Example DAX measures (adjust table names after importing):

```DAX
Total Declared = SUM(v_period_reconciliation[declared_amount])

Total Paid = SUM(v_period_reconciliation[paid_amount])

Total Outstanding = SUM(v_period_reconciliation[outstanding_amount])

Periods With Missing Returns =
CALCULATE(
    COUNTROWS(v_compliance_exceptions),
    v_compliance_exceptions[missing_return_flag] = TRUE()
)

Potential Underdeclaration Periods =
CALCULATE(
    COUNTROWS(v_compliance_exceptions),
    v_compliance_exceptions[possible_underdeclaration_flag] = TRUE()
)
```

## Visual and control guidance

- Use a clear date/period slicer and employer/sector filters.
- Display currency as SZL / E according to the chosen demo convention.
- Show the definition and calculation basis for each KPI.
- Include a visible note: “Risk indicators require human verification; they are not findings of fraud.”
- Restrict access to authorised viewers; connect using a read-only database role.
- Do not publish database credentials or confidential employer data in a public report.
