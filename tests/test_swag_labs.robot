*** Settings ***
Library    SeleniumLibrary

Suite Setup     Open Swag Labs Page
Suite Teardown  Close All Browsers

*** Variables ***
${URL}        https://tasneemroza.github.io/robot-testing-project/swag_labs.html
${BROWSER}    chrome

*** Test Cases ***

Swag Labs Full Purchase Flow Test
    Login With Credentials    standard_user    secret_sauce

    Add Items To Cart
    Open Cart
    Try Remove Item
    Complete Checkout

    Wait Until Page Contains    Thank You For Your Order    10s
    Page Should Contain         Thank you


*** Keywords ***

Open Swag Labs Page
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver

    Call Method    ${options}    add_argument    --headless
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage

    Open Browser    ${URL}    chrome    options=${options}
    Maximize Browser Window
    Set Selenium Speed    0.5s
    Set Selenium Timeout    10s

Login With Credentials
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    id:username    10s
    Input Text    id:username    ${username}
    Input Text    id:password    ${password}
    Click Element    id:login-button
    Wait Until Element Is Visible    id:products-grid    10s

Add Items To Cart
    Click Element    xpath=(//button[contains(text(),'Add to Cart')])[1]
    Sleep    1s
    Click Element    xpath=(//button[contains(text(),'Add to Cart')])[2]
    Sleep    1s

Open Cart
    Click Element    css:.cart-icon

Try Remove Item
    Run Keyword And Ignore Error
    ...    Click Element    xpath=(//button[contains(text(),'Remove')])[1]

Complete Checkout
    Wait Until Element Is Visible    id:first-name    10s
    Input Text    id:first-name    Tasneem
    Input Text    id:last-name     Roza
    Input Text    id:postal-code   50100
    Click Element    xpath=//button[contains(text(),'Complete Purchase')]