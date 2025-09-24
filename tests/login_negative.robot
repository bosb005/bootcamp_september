*** Settings ***
Library    Browser
Resource   ../resources/keywords/login_keywords.robot
Resource   ../resources/variables/login_variables.robot

*** Test Cases ***
Invalid Username
    Open Login Page
    Input Credentials And Submit    invaliduser    ${PASSWORD}
    Wait For Elements State    id=error    visible    5s
    Element Text Should Be    id=error    Your username is invalid!

Invalid Password
    Open Login Page
    Input Credentials And Submit    ${USERNAME}    wrongpass
    Wait For Elements State    id=error    visible    5s
    Element Text Should Be    id=error    Your password is invalid!
