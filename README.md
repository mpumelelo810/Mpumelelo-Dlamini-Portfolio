# Employer Contribution Compliance Monitoring & Risk Analytics

**Portfolio project for the ENPF Graduate Trainee – Compliance Analyst opportunity (December 2026).**

> **Status: Project foundation and analytical design created; implementation is in progress.**
>
> This is an independent learning/portfolio project. It is not an ENPF system, is not endorsed by ENPF, and does not use ENPF records or real member/employer data. Any future demonstration dataset must be synthetic. Risk flags are screening indicators for human review, not findings of fraud or legal non-compliance.

## 1. Purpose

Demonstrate how an analyst could reconcile employer payroll declarations, contribution returns and payment records to support compliance monitoring, employer risk profiling, management reporting and risk-based inspection planning.

The project is aligned to the advertised responsibilities of the ENPF Graduate Trainee – Compliance Analyst role: compliance trend analysis, dashboards and KPIs, employer risk registers, identifying potential contribution discrepancies, prioritising follow-up and communicating findings.

## 2. Questions the analysis will answer

- Which employers have not submitted a return for an expected contribution period?
- Which submitted returns appear late, incomplete or inconsistent with payroll declarations?
- What is the difference between expected, declared and paid contributions?
- Which balances remain outstanding, and how old are they?
- Which employers should be reviewed first based on transparent, explainable indicators?
- Are exception volumes, outstanding balances and payment timeliness improving over time?

## 3. Proposed workflow

1. **Capture and validate** employer, payroll, contribution-return and payment records.
2. **Apply approved rules** using effective-dated contribution parameters. Rates, ceilings, due dates and penalties must be verified against current legislation and official ENPF guidance before use.
3. **Reconcile** expected contributions against declarations and allocated payments.
4. **Generate exceptions** for missing returns, late submissions, underpayments, unmatched payments and data-quality issues.
5. **Prioritise review** with transparent risk indicators and retain an audit trail of human decisions.
6. **Report** trends and case queues through SQL, Excel and Power BI.

## 4. Proposed technology

| Tool | Intended use |
|---|---|
| PostgreSQL / Supabase | Relational data store and reporting views |
| SQL | Validation, reconciliation, exception logic and risk indicators |
| Microsoft Excel | Reconciliation checks, exception register and management schedules |
| Power BI Desktop | Compliance overview, employer profiles and trend dashboards |
| Python | Optional synthetic-data generation and quality checks |

No live database, Power BI report or finished Excel workbook is claimed to exist yet. They will be added and tested as the project progresses.

## 5. Repository structure

- `docs/project-methodology.md` — scope, analysis approach, limitations and controls.
- `docs/data-dictionary.md` — proposed entities and fields.
- `sql/001_schema.sql` — proposed PostgreSQL tables and constraints.
- `sql/002_reconciliation_views.sql` — initial reconciliation and exception views.
- `power-bi/README.md` — proposed dashboard pages and measures.
- `excel/README.md` — proposed workbook design and checks.
- `reports/management-report-template.md` — monthly reporting template.

## 6. Important compliance and data safeguards

- Use only synthetic or properly authorised, anonymised data.
- Do not store personal member identifiers in the public repository.
- Keep credentials, API keys and service-role keys out of source control.
- Use a read-only database role for BI tools.
- Keep contribution rules effective-dated and document their official source and approval date.
- Do not label an employer as fraudulent based solely on an automated flag.
- Record evidence, reviewer, action, outcome and review date for each investigated exception.

## 7. Current progress

- [x] Defined the compliance-monitoring use case and analytical questions.
- [x] Documented the proposed data model and methodology.
- [x] Added an initial PostgreSQL schema and reconciliation views.
- [ ] Validate legal/business rules against current official sources.
- [ ] Generate and quality-check a synthetic demonstration dataset.
- [ ] Execute SQL against a dedicated test database.
- [ ] Build and validate the Excel reconciliation workbook.
- [ ] Build Power BI dashboards and capture screenshots.
- [ ] Add a worked case study and findings report.

## 8. Disclaimer

This project is for educational and recruitment-portfolio demonstration only. It does not provide legal advice, determine statutory liability, or represent actual ENPF operations. All business rules must be confirmed with authoritative current sources before operational use.
