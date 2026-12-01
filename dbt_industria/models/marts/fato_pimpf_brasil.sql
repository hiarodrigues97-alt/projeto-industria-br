select data, variavel_codigo, variavel, atividade_codigo, atividade, unidade, valor
from {{ ref('stg_pimpf_brasil') }}
