*** Settings ***
Resource          ../../resources/base.robot

*** Keywords ***
Buscar todos os posts
    ${RESPONSE_GET_POSTS}=    GET    url=${URL_PLACEHOLDER}/posts    expected_status=200

    Log   ${RESPONSE_GET_POSTS.json()}

Buscar posts por id
    ${RESPONSE_GET_POSTS_BY_ID}=    GET    url=${URL_PLACEHOLDER}/posts/4    expected_status=200

    Log   ${RESPONSE_GET_POSTS_BY_ID.json()}

    ${BODY}=    Set Variable    ${RESPONSE_GET_POSTS_BY_ID.json()}
    Should Be Equal As Integers    ${BODY['id']}    4

Criar novo post
    [Arguments]		${title_here}    ${body_here}    ${user_id_here}

    ${HEADER}=    Create Dictionary    Content-Type=application/json
    ${BODY}=      Format String		   ${EXECDIR}/files/post.json
		...                            title_here=${title_here}
		...                            body_here=${body_here}
		...                            user_id_here=${user_id_here}

    ${RESPONSE_POST}=    POST          url=${URL_PLACEHOLDER}/posts
    ...                                data=${BODY}    
    ...                                headers=${HEADER}    
    ...                                expected_status=201

    Log   ${RESPONSE_POST.json()}

Alterar post existente
    [Arguments]		${id_here}    ${title_here}    ${body_here}    ${user_id_here}

    ${HEADER}=    Create Dictionary    Content-Type=application/json
    ${BODY}=      Format String		   ${EXECDIR}/files/post.json
        ...                            title_here=${title_here}
        ...                            body_here=${body_here}
        ...                            user_id_here=${user_id_here}

    ${RESPONSE_PUT}=     PUT           url=${URL_PLACEHOLDER}/posts/${id_here}
    ...                                data=${BODY}    
    ...                                headers=${HEADER}    
    ...                                expected_status=200

    Log   ${RESPONSE_PUT.json()}