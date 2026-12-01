select data, selic_meta, selic_efetiva_mes, ipca_mensal, ipca_12m, cambio_venda_media, ibc_br
from {{ ref('stg_bcb_mensal') }}
