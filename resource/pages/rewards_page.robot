*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/NoBroker_rewards_locators.robot


*** Keywords ***
Verify New Window opened
    ${windows}=    Get Window Handles
    Length Should Be    ${windows}   2

Click Rewards Button
    [Documentation]    Clicks the Rewards button on homepage
    Wait Until Element Is Visible    ${Rewards_button}    timeout=10s
    ${current_url}=    Get Location
    Click Element    ${Rewards_button}
    [Return]    ${current_url}
    Sleep    3s

Switch To Rewards Window And Verify
    [Documentation]    Waits for a new window, switches to it
    [Arguments]    ${original_url}
    Wait Until Keyword Succeeds    10 times    1s    Verify new window opened
    ${windows}=    Get Window Handles
    Switch Window    ${windows}[1]
    ${new_url}=    Get Location
    Log    Original URL: ${original_url}
    Log    New URL: ${new_url}
    Should Not Be Equal    ${new_url}    ${original_url}
    Sleep    10s

Verify Mystery Box Text
    [Documentation]    Verifies that Mystery Box text is visible on the page
    Wait Until Page Contains    Mystery Box    timeout=10s

Verify Scratch Card Text
    [Documentation]    Verifies that Scratch Card text is visible on the page
    Wait Until Page Contains    Scratch Card    timeout=10s

Complete Rewards Flow
    [Documentation]    Performs the complete rewards flow: click rewards button, switch to new window, verify Mystery Box and Scratch Card text
    ${original_url}=    Click Rewards Button
    Switch To Rewards Window And Verify    ${original_url}
    Verify Mystery Box Text
    Verify Scratch Card Text
    [Return]    True

