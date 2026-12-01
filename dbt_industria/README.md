# dbt: camadas staging e marts

Substitui as views do `sql/views_marts.sql` por modelos versionados, testados e documentados.

```
raw (pipeline Python)  ->  staging (limpeza)  ->  marts (modelo para o Power BI)
```

| Camada | Modelos | O que faz |
|---|---|---|
| staging | `stg_pimpf_brasil`, `stg_pimpf_uf`, `stg_bcb_mensal`, `stg_ons_carga_mensal` | nomes limpos, tipos corretos, sem valores vazios |
| marts | `dim_calendario`, `dim_atividade`, `fato_pimpf_brasil`, `fato_pimpf_uf`, `fato_macro`, `fato_carga` | mesmas tabelas e colunas que o Power BI já usa |

## Como rodar

1. Instale o dbt (de preferência em um ambiente virtual separado):
   ```
   pip install -r ../requirements-dbt.txt
   ```
2. Informe a senha por variável de ambiente (o `profiles.yml` não guarda segredos):
   ```
   $env:DBT_PASSWORD="SUA_SENHA"      # PowerShell
   export DBT_PASSWORD="SUA_SENHA"    # Linux/macOS
   ```
3. Dentro da pasta `dbt_industria/`:
   ```
   dbt debug        # confere a conexão
   dbt deps         # baixa o dbt_utils
   dbt build        # roda os modelos e os testes
   dbt docs generate
   dbt docs serve   # documentação e grafo de linhagem
   ```

## Migrando das views do Python para o dbt

1. Rode o carregamento no modo dbt: `python main.py --modo carregar --views dbt`.
   Ele apaga as views antigas do `marts` (se existirem) e recarrega o `raw`, sem recriar views.
2. Rode `dbt build` nesta pasta.
3. No Power BI, clique em Atualizar. Os nomes de tabelas e colunas são os mesmos.

A cada nova carga do `raw`, rode `dbt build` em seguida (no futuro, o Airflow faz isso).

## Decisões

- **Tabelas, e não views.** O pipeline recria as tabelas do `raw` com `DROP`, e uma view que
  dependesse delas bloquearia a recarga.
- **Schemas fixos** (`staging` e `marts`) pela macro `generate_schema_name`, para manter os
  nomes que o Power BI consome.
- **Testes** de chave única, valores não nulos, valores aceitos e integridade entre fatos e
  dimensões. Os testes de `fato_macro` e `fato_carga` contra o calendário são avisos
  (`warn`), porque o Banco Central e o ONS podem ter meses além do último mês da PIM-PF.
