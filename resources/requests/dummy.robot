*** Settings ***
Resource          ../../resources/base.robot

*** Keywords ***
Realizar login no dummy
    [Arguments]     ${USERNAME}    ${PASSWORD}    ${EXPIRES}

    ${HEADERS}=    Create Dictionary    Content-Type=application/json
    
    ${RESPONSE_LOGIN}=    POST          url=${API_LOGIN}
    ...                                 headers=${HEADERS}    
    ...                                 data={"username": "emilys", "password": "emilyspass", "expiresInMins": 30}
    ...                                 expected_status=200

    Log   ${RESPONSE_LOGIN.json()}

    Set Suite Variable    ${RESPONSE_LOGIN}

Buscar informações do usuário logado

    ${HEADERS}=    Create Dictionary    Authorization=Bearer ${RESPONSE_LOGIN.json()}[accessToken]
    
    ${RESPONSE_ME}=    GET              url=${API_DUMMY_ME}
    ...                                 headers=${HEADERS}
    ...                                 expected_status=200

    Log   ${RESPONSE_ME.json()}

    Set Test Variable    ${RESPONSE_ME}

Validar se os dados do usuário estão corretos
    [Arguments]    ${FIRSTNAME}    ${AGE}

    Should Be Equal    ${FIRSTNAME}    ${RESPONSE_ME.json()}[firstName]
    Should Be Equal    "${AGE}"          "${RESPONSE_ME.json()}[age]"        # Aspas torna string, é bom quando se quer só verificar conteúdo, sem ter que validar tipo.

Atualizar token de acesso

    ${HEADERS}=    Create Dictionary    Content-Type=application/json

    ${RESPONSE_ACCESS}=    POST         url=${API_REFRESH}
    ...                                 headers=${HEADERS}
    ...                                 data={"refreshToken": "${RESPONSE_LOGIN.json()}[refreshToken]", "expiresInMins": 30}
    ...                                 expected_status=200

    Log   ${RESPONSE_ACCESS.json()}

Cadastrar produto no dummy

    ${HEADERS}=    Create Dictionary    Content-Type=application/json
    ...                                 Authorization=Bearer ${RESPONSE_LOGIN.json()}[accessToken]

    ${RESPONSE_PRODUTO}=    POST        url=${API_ADDPRODUTO}
    ...                                 headers=${HEADERS}
    ...                                 data={"title": "iPhone 9"}
    ...                                 expected_status=201

    Log   ${RESPONSE_PRODUTO.json()}