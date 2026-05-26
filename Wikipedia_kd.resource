*** Settings ***
Documentation    Кейводы для Википедии
Resource    Wikipedia_variables.resource


*** Keywords ***
Open Wikipedia And Search Paris
    [Documentation]    Открыть Википедию, в строке поиска вписать "Париж", запросить результаты

    Wait Until Element Is Visible    ${SEARCH_STRING}    timeout=5s

    Input Text    ${SEARCH_STRING}    text=Париж

    Click Button    ${BUTTON_SEARCH}

    Wait Until Element Is Visible    ${NEW_PAGE_TITLE}

    Sleep    2s

Invalid Authorization
    [Documentation]    Данные для авторизации
    [Arguments]    ${login}    ${password}

    Wait Until Element Is Visible    //li[@id="pt-login-2"]

    Click Element    //li[@id="pt-login-2"]

    Wait Until Element Is Visible    //h1[@id="firstHeading"]

    Input Text    //input[@id="wpName1"]    text=${login}
    Input Password    //input[@id="wpPassword1"]    password=${password}

    Click Button    //button[@class="mw-htmlform-submit cdx-button cdx-button--weight-primary cdx-button--action-progressive"]

Check Image
    [Documentation]    Проверка загрузки картинки в результате запроса

    Wait Until Element Is Visible    ${SEARCH_STRING}

    Input Text    ${SEARCH_STRING}    text=Анапа

    Click Button    ${BUTTON_SEARCH}

    ${image}=
    ...    Run Keyword And Return Status
    ...    Wait Until Element Is Visible
    ...    (//img[@decoding="async"])[1]

    IF    ${image}

        Sleep    3s

    ELSE

        Reload Page

    END

Check Related Projects
    [Documentation]    Проверка родственных проектов Википедии (Цикл FOR)

    Wait Until Element Is Visible    //h1 [@class="firstHeading mw-first-heading"]

    Scroll Element Into View    locator=//li[@id="mwDOA"]

    @{related_project}=    Get WebElements    (//a[@rel="mw:WikiLink/Interwiki"])[position()>=10 and position()<=12]

    FOR    ${project}    IN    @{related_project}

        Click Element    locator=${project}    modifier=CTRL

        Switch Window    NEW

        ${title}=
        ...    Run Keyword And Return Status
        ...    Wait Until Element Is Visible
        ...    //h1 [@class="firstHeading mw-first-heading"]

        IF    ${title}

            Switch Window    MAIN

        ELSE

            Fail    msg=Тест провален

        END

    END

Check Button Hidden    # robocop: off=DEPR05
    [Documentation]    Проверка кнопки "скрыть" внешний вид на главной странице Википедии

    Wait Until Element Is Visible    (//button[@class="vector-pinnable-header-toggle-button vector-pinnable-header-unpin-button"])[4]

    ${button_hidden}=    Set Variable    ${True}

    WHILE    ${button_hidden}
        Click Element    (//button[@class="vector-pinnable-header-toggle-button vector-pinnable-header-unpin-button"])[4]
        ${button_hidden}=
        ...    Run Keyword And Return Status
        ...    Element Should Be Visible
        ...    (//button[@class="vector-pinnable-header-toggle-button vector-pinnable-header-unpin-button"])[4]
        Sleep    2s

    END
