*** Settings ***
Resource    ../Pages/LoginPage.robot
Resource    ../Pages/CartPage.robot
Resource    ../Pages/ProductsPage.robot
Resource    ../Pages/CheckoutPage.robot
Resource    ../TestData/TestData.robot

Suite Setup     Open Application Browser
Suite Teardown  Close Application Browser
Test Setup      Login Before Test

*** Test Cases ***
Verify Complete Checkout Flow
    Verify Products Page
    Verify Products are Displayed
    Add Backpack to Cart
    Open Shopping Cart
    Verify Backpack in Cart
    Click Checkout
    Enter Checkout Information
    ...     ${FIRST_NAME_VALUE}
    ...     ${LAST_NAME_VALUE}
    ...     ${POSTAL_CODE_VALUE}
    Click Continue
    Verify Checkout Overview
    Finish Checkout
    Verify Order Confirmation


