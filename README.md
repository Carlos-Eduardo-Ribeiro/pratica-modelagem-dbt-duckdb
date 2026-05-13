# Prática de Modelagem com DBT + DuckDB

Este projeto simula um fluxo completo de engenharia e análise de dados educacionais utilizando conceitos do **Modern Data Stack**.  
Os dados foram ingeridos com `dlt`, armazenados no `DuckDB` e transformados com `dbt`, seguindo uma arquitetura em camadas.

## Objetivo da Análise

Responder à seguinte pergunta:

> **“Escolas mais complexas possuem gestores com maior nível de escolaridade?”**

A análise utilizou dados educacionais do estado do Ceará (`CE`), relacionando:

- Informações das escolas;
- Dados dos gestores escolares;
- Indicadores de escolaridade;
- Níveis de complexidade escolar.

## Hipótese

A hipótese levantada foi:

> Escolas com maior nível de complexidade tendem a possuir gestores com maior nível de formação acadêmica, principalmente em especialização, mestrado e doutorado.

## Tecnologias Utilizadas

- Python
- SQL
- dlt
- DuckDB
- dbt
- Pandas
- Matplotlib
- DBeaver

## Arquitetura do Projeto

O projeto foi organizado nas seguintes camadas:

- **Raw**
- **Staging**
- **Intermediate**
- **Serving**

### Camada Raw

Responsável pelo armazenamento bruto dos dados carregados via `dlt`.

Tabelas utilizadas:

- `raw_data.icg_escolas_2025`
- `raw_data.tabela_gestor_escolar_2025`

### Camada Staging

Responsável por:

- Padronização dos nomes das colunas;
- Conversão de tipos;
- Organização inicial dos dados.

#### `stg_icg_escolas_2025`

Tabela com informações das escolas:

- Código da escola;
- Município;
- Estado;
- Dependência administrativa;
- Nível de complexidade escolar.

#### `stg_tabela_gestor_escolar_2025`

Tabela com informações dos gestores:

- Quantidade de gestores;
- Formação acadêmica;
- Faixa etária;
- Tipo de vínculo;
- Titulação acadêmica.

### Camada Intermediate

Tabela criada:

#### `int_escolas_gestores_ce`

Responsável por:

- Filtrar apenas escolas do Ceará (`CE`);
- Relacionar escolas e gestores;
- Consolidar métricas educacionais;
- Calcular o total de gestores pós-graduados.

#### Métrica calculada

```sql
quantidade_total_gestores_pos_graduados =
especializacao + mestrado + doutorado
```

### Camada Serving

Tabela criada:

#### `srv_complexidade_escolar_escolaridade_gestores`

Responsável pela geração dos indicadores finais da análise.

Métricas produzidas:

- Média de gestores pós-graduados;
- Média de gestores com mestrado;
- Média de gestores com doutorado;
- Agrupamento por nível de complexidade escolar.

## Resultado da Pesquisa

| Complexidade Escolar | Média Pós-Graduação | Média Mestrado | Média Doutorado |
|---|---|---|---|
| 1 | 0.7176 | 0.0170 | 0.0032 |
| 2 | 0.8482 | 0.0403 | 0.0043 |
| 3 | 0.8700 | 0.0339 | 0.0083 |
| 4 | 0.8886 | 0.0864 | 0.0119 |
| 5 | 0.8729 | 0.0282 | 0.0025 |
| 6 | 0.8922 | 0.0299 | 0.0059 |

## Conclusão

Os resultados indicam uma tendência de que escolas com maior nível de complexidade apresentem gestores com níveis mais elevados de escolaridade.

Principais pontos observados:

- Escolas mais complexas possuem maior média de gestores pós-graduados;
- O nível 4 apresentou os maiores índices de mestrado e doutorado;
- A relação não é totalmente linear, mas existem evidências de correlação positiva entre complexidade escolar e qualificação da gestão.

Dessa forma, a hipótese inicial foi **parcialmente confirmada**.