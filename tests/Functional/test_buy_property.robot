*** Settings ***
Library    SeleniumLibrary
Resource    ../resource/pages/login_page.robot
Resource    ../resource/pages/buy_property_page.robot


*** Variables ***
${NoBroker_URL}    https://www.nobroker.in/
${MOBILE_NUMBER}    6377298595
${BROWSER}    Chrome
${LOCALITY_1}    Whitefield
${LOCALITY_2}    Indiranagar


*** Test Cases ***
Test Buy Property Search After Login
    [Documentation]    Test case for buying property search
    ...    1. Login using existing login keyword
    ...    2. Click Buy button
    ...    3. Add up to 3 localities
    ...    4. Click Search button
    ...    5. Verify search results page opens
    Open Browser    ${NoBroker_URL}    ${BROWSER}
    Maximize Browser Window
    Perform Complete Login Flow    ${MOBILE_NUMBER}
    Search Buy Property    ${LOCALITY_1}    ${LOCALITY_2}
    Sleep    3s
    [Teardown]    Close Browser

