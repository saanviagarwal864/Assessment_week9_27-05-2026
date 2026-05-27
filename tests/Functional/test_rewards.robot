*** Settings ***
Library    SeleniumLibrary
Resource    ../resource/pages/login_page.robot
Resource    ../resource/pages/rewards_page.robot


*** Variables ***
${NoBroker_URL}    https://www.nobroker.in/
${MOBILE_NUMBER}    6377298595
${BROWSER}    Chrome


*** Test Cases ***
Test Rewards After Login
    [Documentation]    1. Login using existing login keyword
    ...    2. Click Rewards button
    ...    3. Verify redirect to new window
    ...    4. Verify Mystery Box text is visible
    ...    5. Verify Scratch Card text is visible
    Open Browser    ${NoBroker_URL}    ${BROWSER}
    Maximize Browser Window
    Perform Complete Login Flow    ${MOBILE_NUMBER}
    Complete Rewards Flow
    [Teardown]    Close All Browsers

