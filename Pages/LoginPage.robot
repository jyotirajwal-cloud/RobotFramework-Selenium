*** Settings ***
Library     SeleniumLibrary
Resource    ../TestData/TestData.robot

*** Variables ***

${USERNAME_FIELD}       id=user-name
${PASSWORD_FIELD}       id=password
${LOGIN_BUTTON}         id=login-button

*** Keywords ***
#Open Login Page
#    Open Browser    ${URL}      chrome
#    Maximize Browser Window

Login Before Test
    Navigate to Login Page
    Login with Valid Credentials

Login with Valid Credentials
    Enter Username    ${Valid_Username}
    Enter Password    ${Valid_Password}
    Click Login Button

#below code is to avoid password change popup and for local chrome execution
# without Github actions

#Open Application Browser
#    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
#    ${prefs}=    Create Dictionary
#    ...    credentials_enable_service=${False}
#    ...    profile.password_manager_enabled=${False}
#    ...    profile.password_manager_leak_detection=${False}
#    Call Method    ${options}    add_experimental_option    prefs    ${prefs}
#    Open Browser    ${URL}    chrome    options=${options}
#    Maximize Browser Window

# We want to run this project locally as well as using Github Actions in which Chrome
#runs in headless mode

Open Application Browser
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver

    ${headless}=    Get Variable Value    \${HEADLESS}    ${False}

    ${prefs}=    Create Dictionary
    ...    credentials_enable_service=${False}
    ...    profile.password_manager_enabled=${False}
    ...    profile.password_manager_leak_detection=${False}

    Call Method    ${options}    add_experimental_option    prefs    ${prefs}

    IF    ${headless}
        Call Method    ${options}    add_argument    --headless
    END

    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage

    Open Browser    ${URL}    chrome    options=${options}
    Maximize Browser Window


Navigate to Login Page
    Go To    ${URL}

Close Application Browser
    Close Browser

Enter Username
    [Arguments]     ${USERNAME}
    Input Text    ${USERNAME_FIELD}    ${USERNAME}

Enter Password
    [Arguments]     ${PASSWORD}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}

Click Login Button
    Click Button    ${LOGIN_BUTTON}

Verify Successful Login
    Wait Until Page Contains    Products    timeout=10s

Verify Invalid Login Error
    Wait Until Page Contains
    ...     Epic sadface: Username and password do not match any user in this service
    ...     timeout=10s

