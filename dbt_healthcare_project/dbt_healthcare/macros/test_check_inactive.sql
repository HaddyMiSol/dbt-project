{% test check_inactive(model, column_name) %}

with validation as (

    select
        {{ column_name }} as current_art_status

    from {{ model }}

),

flag as (

    select
        current_art_status

    from validation
    where current_art_status NOT ILIKE 'Active%' --This will fail if there are other status asides Active, Active Restart
    
    

)

select *
from flag

{% endtest %}