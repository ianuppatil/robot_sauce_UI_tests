*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/sauce_variables.resource


*** Keywords ***
Cart Should Contain Product
    [Arguments]    ${product_name}
    Wait Until Page Contains Element    xpath://div[contains(@class,'cart_item')]//div[contains(@class,'inventory_item_name') and normalize-space()='${product_name}']

Proceed To Checkout
    Wait Until Element Is Visible    ${CHECKOUT_BUTTON}
    Click Element    ${CHECKOUT_BUTTON}
    Go To    ${BASE_URL}${CHECKOUT_INFO_URL_PART}
    Wait Until Location Contains    ${CHECKOUT_INFO_URL_PART}
    Wait Until Element Is Visible    ${FIRST_NAME_INPUT}

