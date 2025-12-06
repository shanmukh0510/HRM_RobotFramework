*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Login Page - Robust
    Open Browser    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login    chrome
    Maximize Browser Window
    Wait Until Element Is Visible    xpath=//input[@placeholder='Username']    10s
    Input Text    xpath=//input[@placeholder='Username']    Admin
    Input Text    xpath=//input[@placeholder='Password']    admin123
    Click Button    xpath=//button[@type='submit']
    Wait Until Page Contains Element    xpath=//a[contains(@href,'dashboard')]    10s
    [Teardown]    Close Browser


