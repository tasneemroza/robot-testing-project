*** Settings ***
Library    SeleniumLibrary
Library    Process
Suite Setup     Start Server And Open Browser
Suite Teardown  Stop Server And Close Browsers

*** Variables ***
${URL}        https://tasneemroza.github.io/robot-testing-project/
${BROWSER}    chrome

*** Test Cases ***

Swag Labs Full Purchase Flow Test
    Login With Credentials    standard_user    secret_sauce
    Wait Until Element Is Visible    id:products-grid    10s
    Add Items To Cart
    Open Cart
    Try Remove Item
    Complete Checkout
    Wait Until Page Contains    Thank You For Your Order    10s
    Page Should Contain    Thank you

*** Keywords ***

Start Server And Open Browser
    ${server}=    Start Process    python    -m    http.server    5500
    ...    cwd=D:/robot-testing-project/docs
    ...    alias=http_server
    Sleep    3s
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.5s
    Set Selenium Timeout    10s
    Wait Until Page Contains Element    tag:body    10s
    Capture Page Screenshot    D:/robot-testing-project/after_open.png

Stop Server And Close Browsers
    Close All Browsers
    Terminate Process    http_server

Login With Credentials
    [Arguments]    ${username}    ${password}
    Execute Javascript    window.scrollTo(0, 0)
    Wait Until Element Is Visible    id:login-page    10s
    Wait Until Element Is Visible    id:username    10s
    Input Text    id:username    ${username}
    Input Text    id:password    ${password}
    Click Element    id:login-button
    Wait Until Element Is Visible    id:products-grid    10s

Add Items To Cart
    Wait Until Element Is Visible    xpath=(//button[contains(text(),'Add to Cart')])[1]    10s
    Click Element    xpath=(//button[contains(text(),'Add to Cart')])[1]
    Sleep    1.2s
    Click Element    xpath=(//button[contains(text(),'Add to Cart')])[2]
    Sleep    1.2s

Open Cart
    Click Element    css:.cart-icon

Try Remove Item
    Sleep    1s
    Run Keyword And Ignore Error
    ...    Click Element    xpath=(//button[contains(text(),'Remove')])[1]

Complete Checkout
    Sleep    1s
    Wait Until Element Is Visible    id:first-name    10s
    Input Text    id:first-name    Tasneem
    Input Text    id:last-name     Roza
    Input Text    id:postal-code   50100
    Click Element    xpath=//button[contains(text(),'Complete Purchase')]