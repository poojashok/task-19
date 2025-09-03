*** Settings ***
# Import required libraries
Library    SeleniumLibrary        # For browser automation
Library    BuiltIn               # For Robot Framework’s built-in keywords


*** Variables ***
# Application details
${URL}         https://robotsparebinindustries.com/
${BROWSER}     Chrome

# Test credentials
${USERNAME}    maria
${PASSWORD}    thoushallnotpass


*** Keywords ***

# Launch browser and open login page

Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    id:username    timeout=10s



# Perform login with valid credentials

Login With Valid Credentials
    [Arguments]    ${username}=${USERNAME}    ${password}=${PASSWORD}
    Input Text    id:username    ${username}
    Input Text    id:password    ${password}
    Click Button    xpath=//button[@class='btn btn-primary']
    Wait Until Page Contains Element    //span[@class='username']    timeout=10s



# Validate that login was successful by checking displayed username

Verify Login Successful
    Element Text Should Be    //span[@class='username']    ${USERNAME}



# Log the user out and verify return to login page

Logout Of Application
    Click Button    id:logout
    Wait Until Page Contains Element    xpath=//button[@class='btn btn-primary']    timeout=10s
