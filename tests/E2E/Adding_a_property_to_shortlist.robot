*** Settings ***
Library    SeleniumLibrary
Resource    ../../resource/pages/login_page.robot
Resource    ../../resource/pages/view_shortlisted_properties_page.robot
Resource    ../../resource/pages/buy_property_page.robot
Resource    ../../locators/Add_to_shortlist_locators.robot

*** Variables ***
${NoBroker_URL}    https://www.nobroker.in/
${MOBILE_NUMBER}    6377298595
${BROWSER}    Chrome
${LOCALITY_1}    Whitefield
${LOCALITY_2}    Indiranagar

*** Test Cases ***
E2E Adding property to shortlists
    [Documentation]    1. Login using existing login keyword
    ...    2. Click Buy button
    ...    3. Add up to 3 localities
    ...    4. Click Search button
    ...    5. Verify search results page opens
    ...    6. Click on heart button to add property to wishlist
    ...    7. Click on Profile icon and go to shortlisted properties page
    ...    8. Verify that the property is added to wishlist
    [Teardown]    Close All Browsers
    Open Browser    ${NoBroker_URL}    ${BROWSER}
    Maximize Browser Window
    Perform Complete Login Flow    ${MOBILE_NUMBER}
    Search Buy Property    ${LOCALITY_1}    ${LOCALITY_2}
    Sleep    3s
    Click Element    ${ADD_TO_SHORTLIST_BUTTON}
    Click On My Profile Icon
    Click On Profile option
    Click On Shortlisted properties tab
    Sleep    3s






