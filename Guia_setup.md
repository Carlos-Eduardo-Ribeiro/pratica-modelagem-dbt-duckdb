## 1. Criar o Ambiente

```bash
python -m venv .venv
```

---

## 2. Ativar o Ambiente

### Windows (PowerShell)

```powershell
.\.venv\Scripts\activate
```

Se der erro de permissão:

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
```

### Windows (CMD)

```cmd
.venv\Scripts\activate.bat
```

### Linux/macOS

```bash
source .venv/bin/activate
```

---

## 3. Instalar Dependências

```bash
python -m pip install --upgrade pip
pip install -r requeriments.txt
```

---

# Executar Pipeline dlt

```bash
python pipeline.py
```

---

# Abrir o Banco no DBeaver

Após executar o pipeline:

- Abra o DBeaver;
- Crie uma conexão DuckDB;
- Selecione o arquivo `.duckdb` gerado na pasta `database`.

---

# Inicializar o dbt

Entre na pasta do projeto:

```bash
cd pratica_dbt
```

Execute:

```bash
dbt init
```

---

# Configurar profiles.yml


```bash
Copie o arquivo `profiles.yml.example`
para `C:\Users\SEU_USUARIO\.dbt\profiles.yml`
e ajuste conforme necessário.
```

Ou cópie o exemplo:

```yaml
pratica_dbt:
  outputs:
    dev:
      type: duckdb
      path: database/project_data.duckdb
      threads: 1

  target: dev
```

---

# Validar Configuração

```bash
dbt debug
```

Se tudo estiver correto:

```bash
[OK found and valid]
```

---

# Executar os Models

Executar staging:

```bash
dbt run -s staging
```

Executar intermediate:

```bash
dbt run -s intermediate
```

Executar serving:

```bash
dbt run -s serving
```

Executar tudo:

```bash
dbt run
```

# Rode as análises no notebook:

```bash
jupyter notebook exibir_resultados.ipynb
```

Ou (opcional)

```bash
jupyter lab exibir_resultados.ipynb
```

# Após analisar os resultados no notebook, gere e visualize a documentação do dbt

Gere:
```bash
dbt docs generate
```

Visualize a documentação no navegador:

```bash
dbt docs serve
```

Acesse:

```bash
http://localhost:8080/#!/overview
```