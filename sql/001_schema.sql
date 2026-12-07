-- Employer contribution compliance analytics
-- Educational schema only. Apply in a dedicated test database.
-- Do not run against production ENPF or unrelated projects.

create schema if not exists compliance_demo;

create table if not exists compliance_demo.employers (
    employer_id bigint generated always as identity primary key,
    employer_code text not null unique,
    legal_name text not null,
    sector text,
    registration_date date,
    status text not null default 'ACTIVE'
        check (status in ('ACTIVE', 'INACTIVE', 'SUSPENDED')),
    created_at timestamptz not null default now()
);

create table if not exists compliance_demo.contribution_rules (
    rule_id bigint generated always as identity primary key,
    rule_name text not null,
    effective_from date not null,
    effective_to date,
    employer_rate numeric(9,6) not null check (employer_rate >= 0),
    employee_rate numeric(9,6) not null check (employee_rate >= 0),
    wage_ceiling numeric(14,2) check (wage_ceiling is null or wage_ceiling >= 0),
    payment_due_days integer not null check (payment_due_days >= 0),
    source_title text,
    source_url text,
    source_section text,
    verified_by text,
    verified_at date,
    check (effective_to is null or effective_to >= effective_from)
);

create table if not exists compliance_demo.payroll_declarations (
    payroll_id bigint generated always as identity primary key,
    employer_id bigint not null references compliance_demo.employers(employer_id),
    period_start date not null,
    period_end date not null,
    payroll_total numeric(14,2) not null check (payroll_total >= 0),
    employee_count integer not null check (employee_count >= 0),
    submitted_at timestamptz,
    created_at timestamptz not null default now(),
    check (period_end >= period_start),
    unique (employer_id, period_start, period_end)
);

create table if not exists compliance_demo.contribution_returns (
    return_id bigint generated always as identity primary key,
    employer_id bigint not null references compliance_demo.employers(employer_id),
    period_start date not null,
    period_end date not null,
    declared_amount numeric(14,2) not null check (declared_amount >= 0),
    submitted_at timestamptz,
    return_status text not null default 'SUBMITTED'
        check (return_status in ('SUBMITTED', 'AMENDED', 'CANCELLED')),
    created_at timestamptz not null default now(),
    check (period_end >= period_start)
);

create index if not exists ix_returns_employer_period
    on compliance_demo.contribution_returns(employer_id, period_start, period_end);

create table if not exists compliance_demo.contribution_payments (
    payment_id bigint generated always as identity primary key,
    employer_id bigint references compliance_demo.employers(employer_id),
    payment_date date not null,
    amount numeric(14,2) not null check (amount > 0),
    payment_reference text,
    allocated_period_start date,
    allocated_period_end date,
    allocation_status text not null default 'UNALLOCATED'
        check (allocation_status in ('ALLOCATED', 'UNALLOCATED', 'PARTIAL', 'REVIEW')),
    created_at timestamptz not null default now(),
    check (
        (allocated_period_start is null and allocated_period_end is null)
        or
        (allocated_period_start is not null and allocated_period_end >= allocated_period_start)
    )
);

create index if not exists ix_payments_employer_period
    on compliance_demo.contribution_payments(employer_id, allocated_period_start, allocated_period_end);

create table if not exists compliance_demo.review_cases (
    case_id bigint generated always as identity primary key,
    employer_id bigint not null references compliance_demo.employers(employer_id),
    period_start date,
    exception_type text not null,
    priority text not null default 'MEDIUM'
        check (priority in ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    status text not null default 'OPEN'
        check (status in ('OPEN', 'UNDER_REVIEW', 'ACTION_REQUIRED', 'RESOLVED', 'CLOSED')),
    evidence_summary text,
    reviewer text,
    action_taken text,
    outcome text,
    opened_at timestamptz not null default now(),
    reviewed_at timestamptz,
    closed_at timestamptz
);
