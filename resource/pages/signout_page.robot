*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/signout_locators.robot


*** Keywords ***
Click profile button
    [Documentation]    Clicks on the profile button on the homepage
    Wait Until Element Is Visible    ${profile_icon}    timeout=10s
    Click Element    ${profile_icon}
    Sleep    5s


Click on sign out button
    [Documentation]    Clicks on the signout button to signout from the account
    Wait Until Element Is Visible    ${signout_button}    timeout=10s
    Click Element    ${signout_button}
    Sleep    5s


