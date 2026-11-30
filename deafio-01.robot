#https://docs.google.com/document/d/1ibjUCbpFtDUulbG4zG9aUqKYKZthJ5aK65HAXT3OxPo/edit?tab=t.0
*** Settings ***
Library          SeleniumLibrary
Library          String


Test Setup       Log    Iniciando teste
Test Teardown    Log    Finalizando teste
Test Tags        Desafio

*** Variables ***
${username}    student
${password}    Password123
${url}         https://practicetestautomation.com/practice-test-login/

*** Keywords ***
Abrindo o navegador e acessar site
    Set Selenium Speed    value=0.5s
    Open Browser    browser=chrome    url=${url}
Escrever username 
    Input Text    locator=username    text=${username}
Escrever password
    Input Text    locator=password    text=${password}
Entrar no site
    Click Button    locator=submit

*** Test Cases ***
TC01 - Acessar site e logar
    Abrindo o navegador e acessar site
    Escrever username
    Escrever password
    Entrar no site
    