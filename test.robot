*** Settings ***
Library    SeleniumLibrary
Suite Setup         Open Browser           
Suite Teardown      Close Browser   
*** Variables ***


*** Keywords ***



*** Test Cases ***
Open and Login LINE
    Open Browser   https://chiangmuan.igovapp.com    chrome   
    Wait Until Element Is Visible    xpath=//*[@id="root"]/div/nav/header/div/a[1]
    Click Element    xpath=//*[@id="root"]/div/nav/header/div/a[1]
    Wait Until Location Is    https://chiangmuan.igovapp.com/service/explore    30s

Health checkup history
    Wait Until Location Is    https://chiangmuan.igovapp.com/service/explore    30s
    Wait Until Element Is Visible    xpath=//*[@id="root"]/div/main/section/div[3]/div[2]/div/div/a[1]/div    10s
    Click Element    xpath=//*[@id="root"]/div/main/section/div[3]/div[2]/div/div/a[1]/div

    Wait Until Location Is    https://chiangmuan.igovapp.com/health    30s
    Wait Until Element Is Visible   xpath=//*[@id="root"]/div/main/section[2]/div/div[2]/div[1]/a    10s
    Click Element    xpath=//*[@id="root"]/div/main/section[2]/div/div[2]/div[1]/a
    
    Wait Until Element Is Visible    xpath=//a[@class="text-primary hover:underline" and normalize-space(.)="ตรวจสอบ" and contains(@href,"/health/diagnostic?id=1579901156266-00137")]    10s
    Click Element    xpath=//a[@class="text-primary hover:underline" and normalize-space(.)="ตรวจสอบ" and contains(@href,"/health/diagnostic?id=1579901156266-00137")]

    Wait Until Location Is    https://chiangmuan.igovapp.com/health/diagnostic?id=1579901156266-00137   30s


#robot test.robot
