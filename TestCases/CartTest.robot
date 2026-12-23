*** Settings ***
Resource    ../Pages/LoginPage.robot
Resource    ../Pages/CartPage.robot
Resource    ../Pages/ProductsPage.robot
Resource    ../TestData/TestData.robot

Suite Setup     Open Application Browser
Suite Teardown  Close Application Browser
Test Setup      Login Before Test

*** Test Cases ***
Verify Cart Functionality
    Verify Products Page
    Verify Products are Displayed
    Add Backpack to Cart
    Open Shopping Cart
    Verify Backpack in Cart
    Remove Backpack from Cart
    Verify Cart is Empty