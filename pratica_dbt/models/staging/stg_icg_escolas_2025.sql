WITH escolas AS (

    SELECT
        nu_ano_censo::BIGINT AS numero_ano_censo,
        no_regiao::VARCHAR AS nome_regiao,
        sg_uf::VARCHAR AS sigla_uf,
        co_municipio::BIGINT AS codigo_municipio,
        no_municipio::VARCHAR AS nome_municipio,
        co_entidade::BIGINT AS codigo_entidade,
        no_entidade::VARCHAR AS nome_entidade,
        no_categoria::VARCHAR AS nome_categoria_escola,
        no_dependencia::VARCHAR AS tipo_dependencia_administrativa,
        complex::BIGINT AS nivel_complexidade_escola

    FROM raw_data.icg_escolas_2025

)

SELECT *
FROM escolas