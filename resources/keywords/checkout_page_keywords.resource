*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/sauce_variables.resource


*** Keywords ***
Complete Checkout
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Wait Until Element Is Visible    ${FIRST_NAME_INPUT}
    Input Text    ${FIRST_NAME_INPUT}    ${first_name}
    Input Text    ${LAST_NAME_INPUT}    ${last_name}
    Input Text    ${POSTAL_CODE_INPUT}    ${postal_code}
    Click Element    ${CONTINUE_BUTTON}
    Go To    ${BASE_URL}${CHECKOUT_OVERVIEW_URL_PART}
    Wait Until Location Contains    ${CHECKOUT_OVERVIEW_URL_PART}
    Click Element    ${FINISH_BUTTON}
    Go To    ${BASE_URL}${CHECKOUT_COMPLETE_URL_PART}

Checkout Should Be Successful
    Wait Until Location Contains    ${CHECKOUT_COMPLETE_URL_PART}
    Wait Until Element Is Visible    ${CHECKOUT_COMPLETE_HEADER}
    Element Text Should Be    ${CHECKOUT_COMPLETE_HEADER}    ${CHECKOUT_SUCCESS_MESSAGE}

