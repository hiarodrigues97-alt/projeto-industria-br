select data, id_subsistema, carga_mwmed
from {{ ref('stg_ons_carga_mensal') }}
