{% test test_pg_dbt_db_employees_is_it_prog(model, column_name) %}

with validation as (

    select
        {{ column_name }} as job_id

    from {{ model }}

),

validation_errors as (

    select
        job_id
    from validation
    where job_id != 'IT_PROG'

)

select *
from validation_errors

{% endtest %}