{% macro function1(x) %}

case when TO_TIMESTAMP({{x}})< CURRENT_DATE THEN 'PAST'
ELSE 'FUTURE' END

{% endmacro %}



{% macro function2(y) %}

case when MONTH(TO_TIMESTAMP({{y}})) in (12,1,2)
then 'WINTER'
when MONTH(TO_TIMESTAMP({{y}})) in (3,4,5)
then 'SPRING'
when MONTH(TO_TIMESTAMP({{y}})) in (6,7,8)
then 'SUMMER'
ELSE 'RAINY'
END 

{% endmacro %}


{% macro function3(z) %}

CASE WHEN DAYNAME(TO_TIMESTAMP({{z}})) IN ('Sat','Sun')
    THEN 'WEEKEND'
    ELSE 'BUISNESSDAY'
    END

{% endmacro %}