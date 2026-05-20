*** Settings ***
Resource    login_page_keywords.resource
Resource    products_page_keywords.resource
Resource    ../variables/common.resource


*** Keywords ***
Login As Standard User
    Login With Credentials    ${STANDARD_USERNAME}    ${STANDARD_PASSWORD}
    Verify Products Page Is Open

