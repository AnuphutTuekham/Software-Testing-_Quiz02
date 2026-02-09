*** Settings ***
Library    SeleniumLibrary
Suite Setup         Open Browser           
Suite Teardown      Close Browser   
*** Variables ***
${EMAIL}    datazxc4@gmail.com
${PASSWORD}    Da_ta0654485617

${EMAIL_INPUT}      name=tid
${PASSWORD_INPUT}   name=tpasswd
${LOGIN_BUTTON}     xpath=//*[@id="app"]/div/div/div/div[2]/div/form/fieldset/div[3]/button

${BASE_URL}         https://chiangmuan.igovapp.com
${LINE_LOGIN_BTN}   xpath=//*[@id="root"]/div/nav/header/div/a[1]
${EXPLORE_URL}      https://chiangmuan.igovapp.com/service/explore
${HEALTH_DATABASE}  xpath=//*[@id="root"]/div/main/section/div[3]/div[2]/div/div/a[1]/div
${HEALTH_HISTORY}   xpath=//*[@id="root"]/div/main/section[2]/div/div[2]/div[1]/a
${HEALTH_URL}       https://chiangmuan.igovapp.com/health
${DIAGNOSTIC}       xpath=//a[@class="text-primary hover:underline" and normalize-space(.)="ตรวจสอบ" and contains(@href,"/health/diagnostic?id=1579901156266-00137")]
${DIAGNOSTIC_URL}   https://chiangmuan.igovapp.com/health/diagnostic?id=1579901156266-00137

*** Keywords ***
Open Browser And Login LINE
    [Documentation]    เปิดเบราว์เซอร์และเข้าสู่ระบบ LINE
    Open Browser    ${BASE_URL}    chrome
    Wait Until Element Is Visible    ${LINE_LOGIN_BTN}    10s
    Click Element    ${LINE_LOGIN_BTN}
    Wait Until Location Is    ${EXPLORE_URL}    30s

Click Health Database
    [Documentation]    คลิกที่ฐานข้อมูลสุขภาพ
    Wait Until Element Is Visible    ${HEALTH_DATABASE}    10s
    Click Element    ${HEALTH_DATABASE}

Click Health History
    [Documentation]    คลิกประวัติการตรวจสุขภาพ
    Wait Until Element Is Visible    ${HEALTH_HISTORY}    10s
    Click Element    ${HEALTH_HISTORY}
    Wait Until Location Is    ${HEALTH_URL}    30s

Click Diagnostic
    [Documentation]    คลิกตรวจสอบ
    Wait Until Element Is Visible    ${DIAGNOSTIC}    10s
    Click Element    ${DIAGNOSTIC}
    Wait Until Location Is    ${DIAGNOSTIC_URL}    30s

Login LINE Account
    [Documentation]    เข้าสู่ระบบ LINE ด้วย email และ password
    Wait Until Element Is Visible    ${EMAIL_INPUT}    10s
    Input Text    ${EMAIL_INPUT}    ${EMAIL}
    Input Text    ${PASSWORD_INPUT}    ${PASSWORD}
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    10s
    Click Element    ${LOGIN_BUTTON}


*** Test Cases ***
Open and Login LINE
    Open Browser And Login LINE
    Login LINE Account
Health checkup history
    Click Health Database
    Click Health History
    Click Diagnostic


#robot test.robot
