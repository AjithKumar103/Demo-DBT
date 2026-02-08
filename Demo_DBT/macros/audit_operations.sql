{% macro audit_operations(action_name) %}

insert into audit_operations_log (operation_name)
values ('{{action_name}}');

{% endmacro %}