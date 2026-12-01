-- PIM-PF por UF: mesma limpeza do Brasil, com o território
select
    data::date                                              as data,
    unidade_da_federacao_codigo::text                       as uf_codigo,
    unidade_da_federacao                                    as uf,
    variavel_codigo::text                                   as variavel_codigo,
    variavel                                                as variavel,
    secoes_e_atividades_industriais_cnae_2_0_codigo::text   as atividade_codigo,
    secoes_e_atividades_industriais_cnae_2_0                as atividade,
    unidade_de_medida                                       as unidade,
    valor_2::numeric                                        as valor
from {{ source('raw', 'pimpf_uf') }}
where valor_2 is not null
