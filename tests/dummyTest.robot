*** Settings ***
Resource          ../resources/base.robot

Suite Setup    Realizar login no dummy    emilys    emilyspass    10

*** Test Cases ***
Verificar se realiza login no dummy
    [Tags]    Login_dummy    

    Realizar login no dummy    emilys    emilyspass    10

Verificar se busca informações do usuário logado
    [Tags]    Buscar_user    Dummy

    # Realizar login no dummy    emilys    emilyspass    5
    Buscar informações do usuário logado
    Validar se os dados do usuário estão corretos    Emily    29

Verificar se atualiza token de acesso
    [Tags]    Atualizar_token    Dummy

    # Realizar login no dummy    emilys    emilyspass    10
    Atualizar token de acesso

Criar um produto no dummy
    [Tags]    Criar_produto    Dummy

    # Realizar login no dummy    emilys    emilyspass    10
    Cadastrar produto no dummy