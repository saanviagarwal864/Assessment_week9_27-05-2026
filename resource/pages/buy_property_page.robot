*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/buy_property_locators.robot


*** Keywords ***
Click Buy Button
    [Documentation]    Clicks on the Buy button/tab on the homepage
    Wait Until Element Is Visible    ${Buy_PROPERTY_BUTTON}    timeout=10s
    Click Element    ${Buy_PROPERTY_BUTTON}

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

Search Buy Property
    [Documentation]    Performs complete buy property search flow
    ...    Accepts multiple localities as arguments
    [Arguments]    @{localities}
    Click Buy Button
    Add Localities    @{localities}
    Click Search Button

