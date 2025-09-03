*** Settings ***
# Load the Selenium library for browser automation
Library    SeleniumLibrary

# Import shared custom keywords from the resource file
Resource    ../resources/login_keywords.robot

# Define suite-level setup and teardown actions
Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser


*** Test Cases ***

# Test Case: Verify successful login functionality

Verify Successful Login Functionality
    [Documentation]    Validates login, verifies username display, and confirms logout.
    Capture Page Screenshot    Post_Login_img.png

    # Perform login using valid credentials
    Login With Valid Credentials    ${USERNAME}    ${PASSWORD}
    Capture Page Screenshot    After_Login_img.png

    # Verify that login was successful by checking the username text
    Verify Login Successful

    # Logout from the application and verify return to login page
    Logout Of Application
    Capture Page Screenshot    post_Logout_img.png
