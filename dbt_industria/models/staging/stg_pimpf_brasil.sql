-- PIM-PF Brasil: nomes limpos, tipos corretos e sem valores vazios ("...", "-", "X" já viraram nulos)
select
    data::date                                              as data,
    variavel_codigo::text                                   as variavel_codigo,
    variavel                                                as variavel,
    secoes_e_atividades_industriais_cnae_2_0_codigo::text   as atividade_codigo,
    secoes_e_atividades_industriais_cnae_2_0                as atividade,
    unidade_de_medida                                       as unidade,
    valor_2::numeric                                        as valor
from {{ source('raw', 'pimpf_brasil') }}
where valor_2 is not null
