*** Settings ***
Documentation    Smoke coverage for the SauceDemo storefront using Robot Framework and SeleniumLibrary.
Resource         ../resources/variables/sauce_variables.resource
Resource         ../resources/keywords/sauce_keywords.resource
Test Setup       Open Browser To Sauce Demo
Test Teardown    Close Browser Session


*** Test Cases ***
Login Test - Verify Products Page Opens
	[Documentation]    Verify a valid user can log in and land on the Products page.
	[Tags]    smoke    login
	Login As Standard User

Invalid Login Test - Verify Error Message
	[Documentation]    Verify an invalid password shows the expected authentication error.
	[Tags]    smoke    login    negative
	Login With Credentials    ${STANDARD_USERNAME}    ${INVALID_PASSWORD}
	Error Message Should Be    ${INVALID_LOGIN_ERROR}

Product Sorting Test - Verify Products Sort Correctly By Price/Name
	[Documentation]    Verify the product catalog sorts correctly for both name and price options.
	[Tags]    smoke    sorting
	Login As Standard User
	Sort Products By    Name (A to Z)
	Product Names Should Be Sorted Ascending
	Sort Products By    Name (Z to A)
	Product Names Should Be Sorted Descending
	Sort Products By    Price (low to high)
	Product Prices Should Be Sorted Ascending
	Sort Products By    Price (high to low)
	Product Prices Should Be Sorted Descending

Add To Cart Test - Verify Product Gets Added To Cart
	[Documentation]    Verify adding a product updates the cart badge and the cart contents.
	[Tags]    smoke    cart
	Login As Standard User
	Add Product To Cart    Sauce Labs Backpack
	Cart Badge Count Should Be    1
	Open Shopping Cart
	Cart Should Contain Product    Sauce Labs Backpack

Checkout Test - Verify User Can Complete Checkout
	[Documentation]    Verify a user can add products to the cart and finish the checkout flow successfully.
	[Tags]    smoke    checkout
	Login As Standard User
	Add Product To Cart    Sauce Labs Backpack
	Add Product To Cart    Sauce Labs Bike Light
	Cart Badge Count Should Be    2
	Open Shopping Cart
	Cart Should Contain Product    Sauce Labs Backpack
	Cart Should Contain Product    Sauce Labs Bike Light
	Proceed To Checkout
	Complete Checkout    ${FIRST_NAME}    ${LAST_NAME}    ${POSTAL_CODE}
	Checkout Should Be Successful

