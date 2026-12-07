# Project methodology

## Objective

Build a reproducible demonstration of employer contribution compliance monitoring using synthetic data. The analysis should help a compliance team identify records that warrant review, understand trends and document follow-up.

## Scope

Included:
- Employer master-data quality checks.
- Expected-versus-declared contribution reconciliation.
- Payment allocation and outstanding-balance monitoring.
- Missing/late return and payment indicators.
- Explainable employer-level risk prioritisation.
- Management reporting and an inspection/follow-up register.

Excluded:
- Access to ENPF production systems or confidential records.
- Automated enforcement decisions or legal determinations.
- Claims that an exception proves deliberate evasion or fraud.
- Hard-coded statutory rates or deadlines without verified source documentation.

## Analytical process

### 1. Data validation
Check unique employer identifiers, valid reporting periods, non-negative monetary values, duplicate returns, duplicate payments, missing dates and invalid employer status. Retain rejected records in a data-quality log rather than silently deleting them.

### 2. Reconciliation
For each employer and contribution period, calculate:
- expected contribution from the approved payroll base and the rule version applicable to that period;
- amount declared in the return;
- payments allocated to that period by the reporting cut-off;
- declared-versus-expected variance;
- paid-versus-declared variance;
- remaining balance and days past due.

A payment should not be allocated twice. Unmatched and excess payments should be separately visible.

### 3. Exception logic
Examples of review indicators:
- return missing after the applicable submission deadline;
- return submitted after its due date;
- declared amount below calculated expected amount;
- allocated payment below declared amount after the due date;
- payment not matched to an employer or period;
- repeated amendments or unusual month-to-month changes.

Each indicator should include the underlying amounts, dates and rule version so a reviewer can reproduce the result.

### 4. Risk prioritisation
Use a transparent score based on observable indicators (for example, aged outstanding balance, repeat late payment and repeated unexplained variance). Document the score weights and test their sensitivity. Avoid presenting the score as a probability of fraud. A reviewer must confirm context and evidence before recommending inspection or enforcement.

### 5. Reporting
Report both counts and values. Segment by period, employer, exception type and status. Distinguish new exceptions from carried-forward cases and show whether balances were resolved.

## Rule governance

Store rates, ceilings, deadlines and any interest/penalty parameters in an effective-dated rules table. Before a rule is activated:
1. locate the current official legal or ENPF source;
2. record the title, section, URL, effective date and retrieval date;
3. have the rule checked by an authorised subject-matter reviewer;
4. test boundary dates and example calculations;
5. retain historical versions for reproducibility.

Until this work is completed, the schema contains configurable placeholders and the SQL deliberately avoids asserting a statutory contribution rate.

## Quality assurance

- Reconcile aggregate totals to source records.
- Test missing, duplicate, zero and negative values.
- Test due-date boundaries and month-end periods.
- Confirm that one payment cannot be allocated more than once.
- Compare sample calculations independently in Excel.
- Review false positives and false negatives using labelled synthetic test cases.
- Keep a change log for rule and scoring changes.

## Limitations

Synthetic records cannot establish how ENPF's actual processes, systems or legislation operate. The project is a skills demonstration and must not be used for operational decisions.
