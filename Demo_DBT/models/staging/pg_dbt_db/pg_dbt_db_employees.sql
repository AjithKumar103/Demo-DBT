{{ config(tags=["emp","src_emp"]) }}

with src_employees as (
  select * from {{ source('pg_dbt_db','employees') }}
),

final as (
  select * from src_employees
  where job_id = 'IT_PROG'
  and hire_date >= '{{ var('hire_date') }}'
)

select * from final