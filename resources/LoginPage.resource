*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/env_variables.robot

*** Variables ***
${USERNAME}     xpath=//input[@placeholder='Username']
${PASSWORD}     xpath=//input[@placeholder='Password']
${LOGIN_BTN}    xpath=//button[@type='submit']
${ERROR_MSG}    xpath=//p[contains(normalize-space(),'CSRF token validation failed')]

*** Keywords ***
Open Login Page
    [Arguments]     ${url}=${BASE_URL}      ${browser}=${BROWSER}
    Open Browser    ${url}     ${browser}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}

Login With Default Admin
    Input Text    ${USERNAME}    ${ADMIN_USER}
    Input Text    ${PASSWORD}    ${ADMIN_PASS}
    Click Button    ${LOGIN_BTN}
    Wait Until Page Contains Element    locator



