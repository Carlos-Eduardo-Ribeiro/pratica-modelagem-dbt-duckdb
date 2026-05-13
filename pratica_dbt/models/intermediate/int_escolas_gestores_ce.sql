WITH escolas AS (

    SELECT *
    FROM {{ ref('stg_icg_escolas_2025') }}
    WHERE sigla_uf = 'CE'

),

gestores AS (

    SELECT *
    FROM {{ ref('stg_tabela_gestor_escolar_2025') }}

)

SELECT

    e.codigo_entidade,
    e.nome_entidade,
    e.nome_municipio,
    e.tipo_dependencia_administrativa,
    e.nivel_complexidade_escola,

    g.quantidade_total_gestores,

    g.quantidade_gestores_graduacao,
    g.quantidade_gestores_especializacao,
    g.quantidade_gestores_mestrado,
    g.quantidade_gestores_doutorado,

    (

        g.quantidade_gestores_especializacao +
        g.quantidade_gestores_mestrado +
        g.quantidade_gestores_doutorado

    ) AS quantidade_total_gestores_pos_graduados

FROM escolas e

LEFT JOIN gestores g
    ON e.codigo_entidade = g.codigo_entidade