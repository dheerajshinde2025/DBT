{% set city = ["Pune","Mumbai","Hyderabad"] %}

{% for i in city %}

    {% if i != "Hyderabad" %}

        {{ i }}

    {% else %}

        I love {{ i }}

    {% endif %}

{% endfor %}


