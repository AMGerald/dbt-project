{% test between_zero_and(model, column_name, max_value) %}

-- Devuelve las filas cuyo valor es negativo o supera max_value (los nulos se ignoran:
-- para eso existe not_null).
select
    {{ column_name }}
from {{ model }}
where {{ column_name }} < 0
   or {{ column_name }} > {{ max_value }}

{% endtest %}
