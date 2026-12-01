select data, uf_codigo, uf, variavel_codigo, variavel, atividade_codigo, atividade, unidade, valor
from {{ ref('stg_pimpf_uf') }}
