*** Settings ***
Resource          ../resources/base.robot

*** Test Cases ***
Buscar lista de posts
    [Tags]    Buscar_lista

    Buscar todos os posts

Buscar um post específico
    [Tags]    Buscar_post

    Buscar posts por id

Criar e alterar um post
    [Tags]    Criar_e_alterar_post
    
    Criar novo post    Teste API Robot Framework
    ...                Criando um post usando o Robot Framework
    ...                10

    Alterar post existente    4
    ...                       Teste API Robot Framework - Alterado
    ...                       Alterando um post usando o Robot Framework
    ...                       10