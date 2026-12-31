#Actual API test scenarios
*** Settings ***
Resource        ../Resources/APIResources.robot
Resource        ../TestData/APIData.robot

Suite Setup     Create API Session

*** Test Cases ***
Verify GET Request Returns 200
        ${response}=    Get Post By ID    ${GET_POST_ID}
        Status Should Be    200     ${response}

        Log    ${response.json()}
        Log To Console    ${response.json()}

Verify POST Request Returns 201
        ${response}=    Create New Post    ${NEW_POST_TITLE}    ${NEW_POST_BODY}    ${USER_ID}
        Status Should Be    201     ${response}

        Should Be Equal    ${response.json()}[title]    ${NEW_POST_TITLE}
        Should Be Equal    ${response.json()}[body]    ${NEW_POST_BODY}
        Should Be Equal As Integers    ${response.json()}[userId]    ${USER_ID}
        Log    ${response.json()}
        Log To Console    ${response.json()}

Verify PUT Request Returns 200
        ${response}=    Update Post    ${UPDATE_POST_ID}    ${UPDATED_TITLE}    ${UPDATED_BODY}    ${USER_ID}
        Status Should Be    200     ${response}

        Should Be Equal    ${response.json()}[title]     ${UPDATED_TITLE}
        Should Be Equal    ${response.json()}[body]    ${UPDATED_BODY}
        Should Be Equal As Integers    ${response.json()}[userId]    ${USER_ID}
        Log    ${response.json()}
        Log To Console    ${response.json()}

Verify DELETE Request Returns 200
         ${response}=    Delete Post    ${UPDATE_POST_ID}

        Status Should Be    200     ${response}

        Log    ${response.json()}
        Log To Console    ${response.json()}

# Negative Scenarios
Verify GET Request Returns 404
        ${response}=    GET On Session
        ...     api_session
        ...     /posts/${INVALID_POST_ID}
        ...     expected_status=404

        Status Should Be    404     ${response}

        Log    ${response.json()}
        Log To Console    ${response.json()}


