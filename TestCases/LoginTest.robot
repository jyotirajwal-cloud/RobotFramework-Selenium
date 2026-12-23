*** Settings ***
Resource        ../Pages/LoginPage.robot
Resource        ../TestData/TestData.robot

Suite Setup     Open Application Browser
Suite Teardown      Close Application Browser
Test Setup      Navigate to Login Page

*** Test Cases ***
Verify Successful Login
    Enter Username    ${Valid_Username}
    Enter Password    ${Valid_Password}
    Click Login Button
    Verify Successful Login


Verify Invalid Login

    Enter Username    ${Invalid_Username}
    Enter Password    ${Invalid_Password}
    Click Login Button
    Verify Invalid Login Error





*** Keywords ***






