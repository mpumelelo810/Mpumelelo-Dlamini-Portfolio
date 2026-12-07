-- Initial reporting views.
-- Important: these views are a starting point. Confirm the legal rule logic,
-- return selection and payment allocation rules with authorised reviewers.

create or replace view compliance_demo.v_latest_returns as
select distinct on (employer_id, period_start, period_end)
    employer_id, period_start, period_end, declared_amount,
    submitted_at, return_status, return_id
from compliance_demo.contribution_returns
where return_status <> 'CANCELLED'
order by employer_id, period_start, period_end, submitted_at desc nulls last, return_id desc;

create or replace view compliance_demo.v_period_reconciliation as
with payroll as (
    select p.employer_id, p.period_start, p.period_end,
           p.payroll_total, p.employee_count, p.submitted_at as payroll_submitted_at
    from compliance_demo.payroll_declarations p
),
latest_return as (
    select * from compliance_demo.v_latest_returns
),
paid as (
    select employer_id, allocated_period_start as period_start,
           allocated_period_end as period_end, sum(amount) as paid_amount
    from compliance_demo.contribution_payments
    where allocation_status in ('ALLOCATED', 'PARTIAL')
      and employer_id is not null
      and allocated_period_start is not null
    group by employer_id, allocated_period_start, allocated_period_end
),
joined as (
    select p.*,
           r.return_id, r.declared_amount, r.submitted_at as return_submitted_at,
           coalesce(pay.paid_amount, 0) as paid_amount,
           rule.rule_id, rule.employer_rate, rule.employee_rate,
           rule.wage_ceiling, rule.payment_due_days
    from payroll p
    left join latest_return r
      on r.employer_id = p.employer_id
     and r.period_start = p.period_start
     and r.period_end = p.period_end
    left join paid pay
      on pay.employer_id = p.employer_id
     and pay.period_start = p.period_start
     and pay.period_end = p.period_end
    left join lateral (
        select cr.*
        from compliance_demo.contribution_rules cr
        where cr.effective_from <= p.period_end
          and (cr.effective_to is null or cr.effective_to >= p.period_start)
        order by cr.effective_from desc
        limit 1
    ) rule on true
)
select j.employer_id, e.employer_code, e.legal_name, j.period_start, j.period_end,
       j.payroll_total, j.employee_count, j.return_id,
       j.declared_amount, j.paid_amount,
       case when j.rule_id is null then null
            else round(least(j.payroll_total, coalesce(j.wage_ceiling, j.payroll_total))
                       * (j.employer_rate + j.employee_rate), 2)
       end as expected_contribution,
       case when j.declared_amount is null then null
            when j.rule_id is null then null
            else round(least(j.payroll_total, coalesce(j.wage_ceiling, j.payroll_total))
                       * (j.employer_rate + j.employee_rate), 2) - j.declared_amount
       end as expected_minus_declared,
       case when j.declared_amount is null then null
            else j.declared_amount - j.paid_amount
       end as declared_minus_paid,
       greatest(coalesce(j.declared_amount, 0) - j.paid_amount, 0) as outstanding_amount,
       j.payroll_submitted_at, j.return_submitted_at, j.rule_id
from joined j
join compliance_demo.employers e on e.employer_id = j.employer_id;

create or replace view compliance_demo.v_compliance_exceptions as
select r.*,
       (r.return_id is null) as missing_return_flag,
       (r.rule_id is null) as missing_verified_rule_flag,
       (r.expected_minus_declared > 0.01) as possible_underdeclaration_flag,
       (r.outstanding_amount > 0.01) as outstanding_balance_flag
from compliance_demo.v_period_reconciliation r;

-- Unallocated payments must be reviewed separately; do not silently discard them.
create or replace view compliance_demo.v_unallocated_payments as
select p.payment_id, p.employer_id, e.employer_code, e.legal_name,
       p.payment_date, p.amount, p.payment_reference, p.allocation_status
from compliance_demo.contribution_payments p
left join compliance_demo.employers e on e.employer_id = p.employer_id
where p.allocation_status in ('UNALLOCATED', 'REVIEW')
   or p.employer_id is null;
