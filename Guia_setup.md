# Exercício Prático: Modern Data Stack (dlt, dbt e DuckDB)

Este projeto simula um fluxo ponta a ponta de extração, carga e transformação de dados educacionais, ingerindo arquivos transacionais com o `dlt` para o `DuckDB` e orquestrando as regras de negócio e versionamento utilizando `dbt`.

---

## 1. Guia de Configuração do Ambiente Virtual

Isole as dependências do projeto utilizando um ambiente virtual.

### 1.1 Criar o Ambiente
No terminal, na raiz do projeto, execute:
```bash
python -m venv .venv
```

### 1.2 Ativar o Ambiente
A forma de ativação depende do sistema operacional e terminal:

Windows (PowerShell): .\.venv\Scripts\activate (Se der erro de permissão: Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process e tente novamente)

Windows (CMD): .venv\Scripts\activate.bat

Linux/macOS: source .venv/bin/activate
Markdown


### 1.3 Atualizar pip e Instalar Dependências
```
python -m pip install --upgrade pip
pip install -r requeriments.txt
```

### Execltar pipiline 1

### Baixa, configurar e conectar ao duckdb gerado com DBVEAVER

### Talvez inicializar dbt init

### configar porfile.yml: vá na sua pasta raiz e execulte o comando "cd .dbt" e abra no vscode com "code ." após isso configure a seu banco de dados a vontade.

## Entre na pasta do dbt e execlte o comando "dbt debug" e verifique se o projeto atende a todos os requisitos para rodar.


