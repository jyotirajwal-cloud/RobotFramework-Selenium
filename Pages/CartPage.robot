*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${CART_ICON}    class=shopping_cart_link
${CART_ITEM}    class=inventory_item_name
${REMOVE_BACKPACK}  id=remove-sauce-labs-backpack
${CART_CONTENTS}    id=cart_contents_container

*** Keywords ***
Open Shopping Cart
    Click Element    ${CART_ICON}
    
Verify Backpack in Cart
    Wait Until Element Is Visible    ${CART_CONTENTS}   timeout=10s
    Element Text Should Be    ${CART_ITEM}    Sauce Labs Backpack

Remove Backpack from Cart
    Click Button    ${REMOVE_BACKPACK}

Verify Cart is Empty
    Page Should Not Contain Element    ${CART_ITEM}



