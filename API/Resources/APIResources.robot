*** Settings ***
Library     RequestsLibrary

*** Variables ***
${BASE_URL}     https://jsonplaceholder.typicode.com/

*** Keywords ***
Create API Session
    Create Session    api_session    ${BASE_URL}

Get Post By ID
    [Arguments]     ${post_id}
    ${response}=    GET On Session      api_session     /posts/${post_id}
    RETURN      ${response}

Create New Post
    [Arguments]     ${title}    ${body}     ${user_id}
    ${payload}=     Create Dictionary
    ...     title=${title}
    ...     body=${body}
    ...     userId=${user_id}
    ${response}=    POST On Session      api_session     /posts   json=${payload}
    RETURN      ${response}

Update Post
    [Arguments]     ${post_id}      ${title}    ${body}     ${user_id}
    ${payload}=     Create Dictionary
    ...     id=${post_id}
    ...     title=${title}
    ...     body=${body}
    ...     userId=${user_id}
    ${response}=    PUT On Session      api_session     /posts/${post_id}   json=${payload}
    RETURN      ${response}

Delete Post
    [Arguments]     ${post_id}
    ${response}=    DELETE On Session   api_session     /posts/${post_id}
    RETURN  ${response}

