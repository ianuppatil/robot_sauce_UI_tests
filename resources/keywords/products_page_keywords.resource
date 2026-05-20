*** Settings ***
Library     Collections
Library     SeleniumLibrary
Resource    ../variables/sauce_variables.resource


*** Keywords ***
Verify Products Page Is Open
    Wait Until Location Contains    ${PRODUCTS_PAGE_URL_PART}
    Wait Until Element Is Visible    ${PAGE_TITLE}
    Element Text Should Be    ${PAGE_TITLE}    ${PRODUCTS_PAGE_TITLE}

Sort Products By
    [Arguments]    ${sort_label}
    Wait Until Element Is Visible    ${SORT_DROPDOWN}
    Select From List By Label    ${SORT_DROPDOWN}    ${sort_label}

Get Product Names
    ${elements}=    Get WebElements    ${INVENTORY_ITEM_NAME}
    @{names}=    Create List
    FOR    ${element}    IN    @{elements}
        ${name}=    Get Text    ${element}
        Append To List    ${names}    ${name}
    END
    RETURN    ${names}

Get Product Prices
    ${elements}=    Get WebElements    ${INVENTORY_ITEM_PRICE}
    @{prices}=    Create List
    FOR    ${element}    IN    @{elements}
        ${text}=    Get Text    ${element}
        ${price}=    Evaluate    float($text.replace('$', ''))
        Append To List    ${prices}    ${price}
    END
    RETURN    ${prices}

Product Names Should Be Sorted Ascending
    ${actual_names}=    Get Product Names
    ${expected_names}=    Evaluate    sorted($actual_names, key=str.casefold)
    Lists Should Be Equal    ${actual_names}    ${expected_names}

Product Names Should Be Sorted Descending
    ${actual_names}=    Get Product Names
    ${expected_names}=    Evaluate    sorted($actual_names, key=str.casefold, reverse=True)
    Lists Should Be Equal    ${actual_names}    ${expected_names}

Product Prices Should Be Sorted Ascending
    ${actual_prices}=    Get Product Prices
    ${expected_prices}=    Evaluate    sorted($actual_prices)
    Lists Should Be Equal    ${actual_prices}    ${expected_prices}

Product Prices Should Be Sorted Descending
    ${actual_prices}=    Get Product Prices
    ${expected_prices}=    Evaluate    sorted($actual_prices, reverse=True)
    Lists Should Be Equal    ${actual_prices}    ${expected_prices}

Add Product To Cart
    [Arguments]    ${product_name}
    ${product_slug}=    Evaluate    $product_name.lower().replace(' ', '-')
    ${add_button}=    Set Variable    id:add-to-cart-${product_slug}
    Wait Until Element Is Visible    ${add_button}
    ${add_button_element}=    Get WebElement    ${add_button}
    Execute JavaScript    arguments[0].click();    ARGUMENTS    ${add_button_element}
    ${remove_button}=    Set Variable    id:remove-${product_slug}
    Wait Until Element Is Visible    ${remove_button}

Cart Badge Count Should Be
    [Arguments]    ${expected_count}
    Wait Until Element Is Visible    ${SHOPPING_CART_BADGE}
    Element Text Should Be    ${SHOPPING_CART_BADGE}    ${expected_count}

Open Shopping Cart
    Click Element    ${SHOPPING_CART_LINK}
    Go To    ${BASE_URL}${CART_PAGE_URL_PART}
    Wait Until Location Contains    ${CART_PAGE_URL_PART}
    Wait Until Element Is Visible    ${CHECKOUT_BUTTON}

