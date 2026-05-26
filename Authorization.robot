*** Settings ***
Documentation    Усложнённые тесты
Resource    Web_kd.resource
Resource    Wikipedia_variables.resource
Resource    Wikipedia_kd.resource
Test Setup    Web_kd.Precondition: Open Browser And Maximize    site_url=https://ru.wikipedia.org/wiki/%D0%92%D0%B8%D0%BA%D0%B8%D0%BF%D0%B5%D0%B4%D0%B8%D1%8F    browser=Chrome
Test Teardown    Postcondition: Close Browser


*** Test Cases ***
Authorization In Wikipedia
    [Documentation]    Авторизация в интернет-энциклопедии Википедии (Data Driven Testing)
    [Template]    Invalid Authorization

    # 1.Валидный логин и невалидный пароль
    ${VALID_LOGIN}    Invalid_password
    # 2.Невалидный логин и валидный пароль
    Invalid_login    ${VALID_PASSWORD}
    # 3. Невалидный логин и невалидный пароль
    Invalid_login    Invalid_password

Checking The loading Of The Image
    [Documentation]    Проверка загрузки картинки в запросе (Условный оператор)

    Check Image

Checking Related Projects
    [Documentation]    Проверка родственных проектов Википедии (Цикл FOR)

    Check Related Projects

Checking The Information Hiding Function
    [Documentation]    Проверка функции сворачия информации на главной странице Википедии (цикл WHILE)

    Check Button Hidden
