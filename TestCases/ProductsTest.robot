*** Settings ***
Library     SeleniumLibrary
Resource    ../Pages/LoginPage.robot
Resource    ../Pages/ProductsPage.robot
Resource    ../TestData/TestData.robot

Suite Setup     Open Application Browser
Suite Teardown  Close Application Browser
Test Setup      Login Before Test

*** Test Cases ***
Verify Products and Add Backpack To Cart
    Verify Products Page
    Verify Products are Displayed
    Add Backpack to Cart
    Verify Cart Count


