select
    mes::date       as data,
    id_subsistema   as id_subsistema,
    carga_mwmed     as carga_mwmed
from {{ source('raw', 'ons_carga_mensal') }}
