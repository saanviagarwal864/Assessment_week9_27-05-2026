*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/view_shortlisted_properties_locators.robot

*** Keywords ***
Click on My Profile Icon
    [Documentation]    Clicks on the profile icon
    Wait Until Element Is Visible    ${Profile_icon}    timeout=10s
    Click Element    ${Profile_icon}
    Sleep    5s

Click on Profile option
    [Documentation]    Clicks on the Profile option in the dropdown
    Wait Until Element Is Visible    ${view_profile_option}    timeout=10s
    Click Element    ${view_profile_option}
    Sleep    5s

Click on Shortlisted properties tab
    [Documentation]    Clicks on the Shortlisted properties tab in the profile page
    Wait Until Element Is Visible    ${Your_shortlists_option}    timeout=10s
    Click Element    ${Your_shortlists_option}
    Page Should Contain    Shortlisted Properties
    Sleep    5s

