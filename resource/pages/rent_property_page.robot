*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/rent_property_locators.robot


*** Keywords ***
Click on rent button
    [Documentation]    Clicks on the Buy button/tab on the homepage
    Wait Until Element Is Visible    ${Rent_PROPERTY_BUTTON}    timeout=10s
    Click Element    ${Rent_PROPERTY_BUTTON}
    Sleep    3s

Select PG to rent
    [Documentation]    Selects the PG option for renting properties
    Wait Until Element Is Visible    ${PG_radio_button}    timeout=10s
    Click Element    ${PG_radio_button}
    Sleep    3s

Add Localities
    [Documentation]    Adds localities to the search field
    ...    Supports adding up to 3 localities
    [Arguments]    @{localities}
    FOR    ${locality}    IN    @{localities}
        Wait Until Element Is Visible    ${input_locality_field}    timeout=10s
        Input Text    ${input_locality_field}    ${locality}
        Sleep    7s
    END

Click Search Button
    [Documentation]    Clicks on the Search button to perform the search
    Wait Until Element Is Visible    ${search_button}    timeout=10s
    Click Element    ${search_button}
    Sleep    3s

Search Rent Property
    [Documentation]    Performs complete rent property search flow
    ...    Accepts multiple localities as arguments
    [Arguments]    @{localities}
    Click on rent button
    Select PG to rent
    Add Localities    @{localities}
    Click Search Button

