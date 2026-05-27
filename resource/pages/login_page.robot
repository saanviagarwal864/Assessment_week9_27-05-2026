*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/login_locators.robot


*** Keywords ***
Click Login Button
    [Documentation]    Clicks on the Login button on the homepage
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    timeout=10s
    Click Element    ${LOGIN_BUTTON}

Enter Mobile Number
    [Documentation]    Enters mobile number in the phone number field
    [Arguments]    ${mobile_number}
    Wait Until Element Is Visible    ${Phone_number_field}    timeout=10s
    Input Text    ${Phone_number_field}    ${mobile_number}

Enter OTP Manually
    [Documentation]    Waits for manual OTP entry (30 seconds for user to enter OTP)
    Sleep    30s

Click Continue Button
    [Documentation]    Clicks on the Continue button to proceed with login
    Wait Until Element Is Visible    ${CONTINUE_BUTTON}    timeout=10s
    Click Element    ${CONTINUE_BUTTON}

Perform Complete Login Flow
    [Documentation]    Performs the complete login flow with mobile number
    [Arguments]    ${mobile_number}
    Click Login Button
    Enter Mobile Number    ${mobile_number}
    Enter OTP Manually
    Click Continue Button

