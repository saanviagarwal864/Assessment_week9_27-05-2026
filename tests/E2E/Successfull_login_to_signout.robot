*** Settings ***
Library    SeleniumLibrary
Resource    ../../resource/pages/login_page.robot
Resource    ../../resource/pages/signout_page.robot

*** Variables ***
${NoBroker_URL}    https://www.nobroker.in/
${MOBILE_NUMBER}    6377298595
${BROWSER}    Chrome    

*** Test Cases ***
Test Successful Login And Signout
    [Documentation]    Test case for successful login using OTP and signout
    ...    1. Open NoBroker website
    ...    2. Click Login button
    ...    3. Enter mobile number
    ...    4. Enter valid OTP (manual)
    ...    5. Click Continue button
    ...    6. Click on profile icon
    ...    7. Click Signout button
    Open Browser    ${NoBroker_URL}    ${BROWSER}
    Maximize Browser Window
    Perform Complete Login Flow    ${MOBILE_NUMBER}
    Click Profile Button
    Click On Sign Out Button
    [Teardown]    Close Browser