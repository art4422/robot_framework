*** Settings ***
Documentation    Ресурсный файл тестов по Википедии
Library    SeleniumLibrary


*** Keywords ***
Precondition: Open Browser And Maximize
    [Documentation]     Предусловие: открыть браузер на полный экран
    [Arguments]    ${site_url}    ${browser}

    Open Browser    url=${site_url}    browser=${browser}
    Maximize Browser Window

Postcondition: Close Browser
    [Documentation]    Постусловие: закрыть браузер

    Close Browser
