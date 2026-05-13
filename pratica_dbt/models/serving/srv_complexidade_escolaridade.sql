SELECT

    nivel_complexidade_escola,

    AVG(quantidade_total_gestores_pos_graduados) 
        AS media_gestores_pos_graduados,

    AVG(quantidade_gestores_mestrado) 
        AS media_gestores_mestrado,

    AVG(quantidade_gestores_doutorado) 
        AS media_gestores_doutorado

FROM {{ ref('int_escolas_gestores_ce') }}

GROUP BY nivel_complexidade_escola

ORDER BY nivel_complexidade_escola