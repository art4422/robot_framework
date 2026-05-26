*** Settings ***
Documentation      Проверка строки поиска в Википедии
Resource           Wikipedia_kd.resource
Test Setup         Precondition: Open Browser And Maximize
...    site_url=https://ru.wikipedia.org/wiki/%D0%92%D0%B8%D0%BA%D0%B8%D0%BF%D0%B5%D0%B4%D0%B8%D1%8F    browser=Chrome
Test Teardown      Postcondition: Close Browser


*** Test Cases ***
Wikipedia Search
    [Documentation]    Проверка строки поиска Википедии при помощи слова Париж

    Wikipedia_kd.Open Wikipedia And Search Paris
