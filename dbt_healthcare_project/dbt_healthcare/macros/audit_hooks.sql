{% macro insert_audits(action_name) -%}
    insert into healthcare_db.analytics.audit_table (audit_type)
    values ('{{ action_name }}'); 
    commit;
{%- endmacro %}