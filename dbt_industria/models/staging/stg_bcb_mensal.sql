select
    data::date          as data,
    selic_meta          as selic_meta,
    selic_efetiva_mes   as selic_efetiva_mes,
    ipca_mensal         as ipca_mensal,
    ipca_12m            as ipca_12m,
    cambio_venda_media  as cambio_venda_media,
    ibc_br              as ibc_br
from {{ source('raw', 'bcb_mensal') }}
