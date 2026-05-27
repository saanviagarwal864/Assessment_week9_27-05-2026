*** Settings ***
Library    SeleniumLibrary
Resource    ../resource/pages/login_page.robot


*** Variables ***
${NoBroker_URL}    https://www.nobroker.in/
${MOBILE_NUMBER}    6377298595
${BROWSER}    Chrome


*** Test Cases ***
Test Successful Login With OTP
    [Documentation]    Test case for successful login using OTP
    ...    1. Open NoBroker website
    ...    2. Click Login button
    ...    3. Enter mobile number
    ...    4. Enter valid OTP (manual)
    ...    5. Click Continue button
    Open Browser    ${NoBroker_URL}    ${BROWSER}
    Maximize Browser Window
    Perform Complete Login Flow    ${MOBILE_NUMBER}
    [Teardown]    Close Browser

