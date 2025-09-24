*** Keywords ***
Open Login Page
    New Browser    headless=False
    New Page    ${LOGIN_URL}

Input Credentials And Submit
    [Arguments]    ${username}    ${password}
    Fill Text    id=username    ${username}
    Fill Text    id=password    ${password}
    Click    id=submit

Should Be Logged In
    Get Text    css=.post-title
    Should Contain    ${OUTPUT}    Logged In Successfully
    # You can add more checks here if needed
