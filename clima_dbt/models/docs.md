{% docs window_start_date %}
Primer día (inclusive, fecha UTC) de la ventana de fechas que se pidió a la API en la carga que originó la fila.
{% enddocs %}

{% docs window_end_date %}
Último día (inclusive, fecha UTC) de la ventana de fechas que se pidió a la API en la carga que originó la fila. Una misma ventana puede cargarse varias veces si el DAG se reejecuta.
{% enddocs %}

{% docs dag_run_id %}
Identificador de la ejecución del DAG de Airflow que cargó la fila. Sirve para trazabilidad: permite saber qué corrida produjo cada dato. Puede ser nulo en cargas manuales.
{% enddocs %}

{% docs latitude %}
Latitud de la ubicación en grados decimales, tal como la devuelve la API (puede diferir ligeramente de la solicitada porque Open-Meteo ajusta a su malla).
{% enddocs %}

{% docs longitude %}
Longitud de la ubicación en grados decimales, tal como la devuelve la API (puede diferir ligeramente de la solicitada porque Open-Meteo ajusta a su malla).
{% enddocs %}

{% docs elevation %}
Elevación de la ubicación en metros sobre el nivel del mar, según la API.
{% enddocs %}

{% docs temperature_c %}
Temperatura del aire a 2 m de altura, en grados centígrados.
{% enddocs %}

{% docs precipitation_mm %}
Precipitación acumulada en la hora anterior, en milímetros. Por ejemplo, el valor de las 14:00 corresponde al intervalo 13:00–14:00.
{% enddocs %}

{% docs wind_speed_kmh %}
Velocidad del viento a 10 m de altura, en kilómetros por hora.
{% enddocs %}

{% docs relative_humidity_pct %}
Humedad relativa del aire a 2 m de altura, en porcentaje (0–100).
{% enddocs %}
