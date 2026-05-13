WITH gestores AS (

    SELECT

        co_entidade::BIGINT AS codigo_entidade,
        qt_gest_bas::BIGINT AS quantidade_total_gestores,
        qt_gest_bas_fem::BIGINT AS quantidade_gestores_feminino,
        qt_gest_bas_masc::BIGINT AS quantidade_gestores_masculino,
        qt_gest_bas_30_39::BIGINT AS quantidade_gestores_30_39_anos,
        qt_gest_bas_40_49::BIGINT AS quantidade_gestores_40_49_anos,
        qt_gest_bas_50_54::BIGINT AS quantidade_gestores_50_54_anos,
        qt_gest_bas_55_59::BIGINT AS quantidade_gestores_55_59_anos,
        qt_gest_bas_60_mais::BIGINT AS quantidade_gestores_60_anos_ou_mais,
        qt_gest_bas_esco_sup_grad::BIGINT AS quantidade_gestores_graduacao,
        qt_gest_bas_esco_sup_pos_espec::BIGINT AS quantidade_gestores_especializacao,
        qt_gest_bas_esco_sup_pos_mestra::BIGINT AS quantidade_gestores_mestrado,
        qt_gest_bas_esco_sup_pos_douto::BIGINT AS quantidade_gestores_doutorado,
        qt_gest_bas_vinculo_concur::BIGINT AS quantidade_gestores_concursados,
        qt_gest_bas_vinculo_contra::BIGINT AS quantidade_gestores_contratados,
        qt_gest_bas_vinculo_clt::BIGINT AS quantidade_gestores_clt

    FROM raw_data.tabela_gestor_escolar_2025

)

SELECT *
FROM gestores