*** Settings ***
Documentation    Переменные для Википедии
Resource    Web_kd.resource


*** Variables ***
${SEARCH_STRING}   (//input[@class="cdx-text-input__input mw-searchInput"])[1]
${BUTTON_SEARCH}     (//button[text()="Найти"])[1]
${NEW_PAGE_TITLE}    css:h1#firstHeading
${VALID_LOGIN}    sdfsdfwesfw@mail.ru
${VALID_PASSWORD}    lgfkdnlgddgf
