*** Settings ***
Library     SeleniumLibrary

*** Variables ***

${PRODUCTS_TITLE}       class=title
${PRODUCT_ITEMS}       css=.inventory_item
${BACKPACK_PRODUCT}     id=add-to-cart-sauce-labs-backpack
${CART_BADGE}           css=.shopping_cart_badge

*** Keywords ***
Verify Products Page
    Wait Until Element Is Visible   ${PRODUCTS_TITLE}   timeout=10s
    Element Text Should Be    ${PRODUCTS_TITLE}    Products

Verify Products are Displayed
    Wait Until Page Contains Element    ${PRODUCT_ITEMS}    timeout=10s
    ${count}=   Get Element Count    ${PRODUCT_ITEMS}
    Should Be True    ${count} > 0
    
Add Backpack to Cart
    Click Button    ${BACKPACK_PRODUCT}

Verify Cart Count
    Element Text Should Be    ${CART_BADGE}    1
    
