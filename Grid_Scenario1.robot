*** Settings ***
Library    SeleniumLibrary
#Test Setup   openBrowserwiththeGridurl 
Library    Collections
Resource    ../Resources/LoginGrid.robot
Library    DateTime

*** Variables ***
${DATE_FORMAT}    %b %d, %Y
${inputstartDate}=    xpath:(//div//input[@name = 'startDate1'])
${inputendDate}=    xpath://div//input[@name='endDate1']
${File_path}=    C:/Users/CP_LPT-117/RobotWorkspace/RFP_Robot/Templates/Robot Framework Automation Setup.docx


*** Test Cases ***
Create a Leave and approve it by the mentor
    openBrowserwiththeGridurl




*** Keywords ***
openBrowserwiththeGridurl
    Open Browser   https://test.salesforce.com/    Chrome
    Maximize Browser Window
    Input Text    xpath://input[@name = 'username']    ${Username}
    Input Password    id:password    ${Password}
    Click Button    xpath://input[@value = 'Log In to Sandbox']
    Sleep   time_=10s 
    Click Element    xpath://button[@class ='slds-button slds-button_neutral search-button slds-truncate']
    Sleep    time_=10s
    Input Text    xpath://div//input[@placeholder = 'Search...']    Sreedhar Pusala
    Press Keys    xpath://div//input[@placeholder = 'Search...']    \n   
    Sleep    time_=10s
    Click Element   xpath://span[@class = 'slds-grid slds-grid_align-spread slds-grid_vertical-align-center']//span[text() = 'Contacts']
    Sleep    time_=10s
    Click Element   xpath://a[@data-refid = 'recordId']
    Sleep    time_=10s
    Click Button    //button[text() = 'Log in to Experience as User']
    Wait Until Element Is Visible    xpath://span[text() = 'Leave Management']/parent::a    timeout=20s
    Execute JavaScript    document.evaluate("//span[text()='Leave Management']/parent::a", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()
   # Click Element    xpath://span[text() = 'Leave Management']/parent::a
    Wait Until Element Is Visible    xpath://button[text() = 'Apply New']/parent::lightning-button   timeout=20s
    Click Element   xpath://button[text() = 'Apply New']/parent::lightning-button
    Sleep    time_=10s
    Click Element   xpath://span[text() = 'Leave']
    Sleep    time_=5s
    Click Button    xpath://button[@name = 'leavetype']
    Sleep    time_=10s
    Click Element    xpath://div[@class = 'slds-listbox slds-listbox_vertical slds-dropdown slds-dropdown_fluid slds-dropdown_left slds-dropdown_length-with-icon-7']//lightning-base-combobox-item[@data-value='Annual Leave']
    Sleep    time_=10s
    ${available leaves} =   Get Text    xpath:(//div//input[@part='input'])[4]
    #${leaves}=    Evaluate    re.search(r'\d+', '''${available leaves}''').group()    re
    Log    Available Leaves: ${available leaves}
    ${StartDate}=    Get Current Date    result_format=${DATE_FORMAT}    increment=22 days
    Input Text    ${inputstartDate}    ${StartDate}
    Sleep    time_=5s
    ${EndDate}=    Get Current Date    result_format=${DATE_FORMAT}    increment=24 days
    Input Text    ${inputendDate}    ${EndDate}  
    Sleep    time_=5s
    Input Text    xpath://div//textarea[@part='textarea']  Testing leave
    Sleep    time_=5s
    ${leaveDuration}=    Get Text    xpath:(//div[@class='slds-form-element__control slds-grow'])[1]
    Log    ${leaveDuration}
    Choose File    xpath://input[@type='file']    ${File_path}
    Sleep    time_=10s
    Double Click Element    xpath://button[text()='Submit']
    Sleep    time_=20s
    #${Leave_Duration}=    Get Text    xpath://tbody//tr[1]//td[4]
    #Log    Leave Duration: ${Leave_Duration}
    #${Total_Leaves}=    Get Text    xpath://p[1]
    Click Link    xpath://span[@class = ' profileName']
    Wait Until Element Is Visible    xpath://a[@title='Logout']    timeout=20s
    Click Element    xpath://a[@title='Logout']
    Sleep    time_=5s
   Click Element    xpath://a[@title='Leaves Requests']
   Sleep    time_=10s
   Click Element    //span[text()='Recently Viewed']
   Sleep    time_=10s
    Click Element    xpath://span[text()='All Leave Requests']


