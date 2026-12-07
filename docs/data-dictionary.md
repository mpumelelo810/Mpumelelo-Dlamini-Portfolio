# Proposed data dictionary

This is a logical design. The SQL schema is the implementation reference and may evolve as the project is tested.

| Entity | Purpose | Important fields |
|---|---|---|
| employers | Employer register | employer_id, employer_code, legal_name, sector, registration_date, status |
| payroll_declarations | Employer-declared payroll totals | employer_id, period_start, period_end, payroll_total, employee_count, submitted_at |
| contribution_returns | Monthly contribution return | employer_id, period_start, period_end, declared_amount, submitted_at, return_status |
| contribution_payments | Payment transactions | employer_id, payment_date, amount, reference, allocation_period |
| contribution_rules | Effective-dated calculation parameters | effective_from, effective_to, employer_rate, employee_rate, wage_ceiling, payment_due_days |
| review_cases | Human review and follow-up | employer_id, period, exception_type, priority, status, reviewer, outcome |

## Data conventions

- Monetary values use decimal precision, not floating-point types.
- Reporting periods use a start and end date.
- Dates are stored consistently; timezone handling is required for timestamps.
- Employer identifiers are internal synthetic identifiers in demonstration data.
- Rates and ceilings are configurable and must not be populated with unverified statutory assumptions.
- A missing return is represented by the absence of a return row for an expected period, not by inventing a zero-valued return.
- Payment allocation should be explicit; unallocated payments remain visible for investigation.

## Proposed derived fields

- expected_contribution: calculated from approved payroll base and applicable rule.
- declared_variance: expected_contribution minus declared_amount.
- paid_variance: declared_amount minus allocated_paid_amount.
- outstanding_amount: greatest of declared_amount minus allocated_paid_amount and zero.
- days_past_due: number of calendar days after the applicable due date, capped at zero before the due date.
- exception_flags: individual boolean indicators, each with evidence fields.
