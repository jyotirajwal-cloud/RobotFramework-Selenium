*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${CHECKOUT_BUTTON}      id=checkout
${FIRST_NAME_LOCATOR}   id=first-name
${LAST_NAME_LOCATOR}    id=last-name
${POSTAL_CODE_LOCATOR}      id=postal-code
${CONTINUE_BUTTON}      id=continue
${FINISH_BUTTON}        id=finish
${SUCCESS_MSG}          class=complete-header

*** Keywords ***
Click Checkout
    Click Button    ${CHECKOUT_BUTTON}

Enter Checkout Information
    [Arguments]   ${first_name}     ${last_name}       ${postal_code}
    Log To Console    First name: ${first_name}
    Log To Console    Last name: ${last_name}
    Log To Console    Pstal code: ${postal_code}

    Log To Console    Locator 1: ${FIRST_NAME_LOCATOR}
    Log To Console    Locator 2: ${LAST_NAME_LOCATOR}
    Log To Console    Locator 3: ${POSTAL_CODE_LOCATOR}

    Input Text    ${FIRST_NAME_LOCATOR}    ${first_name}
    Input Text    ${LAST_NAME_LOCATOR}     ${last_name}
    Input Text    ${POSTAL_CODE_LOCATOR}   ${postal_code}

#    Input Text    id=first-name     ${first_name}
#    Input Text    id=last-name      ${last_name}
#    Input Text    id=postal-code    ${postal_code}


#    Input Text    ${FIRST_NAME}     ${first_name}
#    Input Text    ${LAST_NAME}      ${last_name}
#    Input Text    ${POSTAL_CODE}    ${postal_code}

Click Continue
    Click Button    ${CONTINUE_BUTTON}

Verify Checkout Overview
    Wait Until Page Contains    Checkout: Overview      timeout=10s
    Page Should Contain    Sauce Labs Backpack

Finish Checkout
    Click Button    ${FINISH_BUTTON}

Verify Order Confirmation
    Wait Until Element Is Visible    ${SUCCESS_MSG}     timeout=10s
    Element Text Should Be    ${SUCCESS_MSG}    Thank you for your order!
