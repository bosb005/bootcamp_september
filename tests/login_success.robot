*** Settings ***
Library    Browser
Resource   ../resources/keywords/login_keywords.robot
Resource   ../resources/variables/login_variables.robot

*** Test Cases ***
Successful Login
    Open Login Page
    Input Credentials And Submit    ${USERNAME}    ${PASSWORD}
    Wait For Elements State    css=.post-title    visible    5s
    Should Be Logged In
