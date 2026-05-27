*** Settings ***
Library    SeleniumLibrary
Resource    ../resource/pages/view_shortlisted_properties_page.robot
Resource    ../resource/pages/login_page.robot


*** Variables ***
${NoBroker_URL}    https://www.nobroker.in/
${MOBILE_NUMBER}    6377298595
${BROWSER}    Chrome


*** Test Cases ***
Test View Shortlisted Properties After Login
    [Documentation]    1. Login using existing login keyword
    ...    2. Click on Profile icon
    ...    3. Click on my profile option
    ...    4. Click on Shortlisted Properties option
    ...    5. Verify redirect to shortlisted properties page
    Open Browser    ${NoBroker_URL}    ${BROWSER}
    Maximize Browser Window
    Perform Complete Login Flow    ${MOBILE_NUMBER}
    Click On My Profile Icon
    Click On Profile option
    Click On Shortlisted properties tab
    [Teardown]    Close All Browsers

