#https://docs.google.com/document/d/1ibjUCbpFtDUulbG4zG9aUqKYKZthJ5aK65HAXT3OxPo/edit?tab=t.0
*** Settings ***
Library          SeleniumLibrary
Library          String


Test Setup       Log    Iniciando teste
Test Teardown    Log    Finalizando teste
Test Tags        Desafio

*** Variables ***

#Constantes
${USERNAME}    student
${PASSWORD}    Password123
${URL}         https://practicetestautomation.com/practice-test-login/
${SELENIUM SPEED}    0.5s
${BROWSER}    chrome

#locators
${INPUT_USERNAME}    username
${INPUT_PASSWORD}    password
*** Keywords ***
Abrindo o navegador e acessar site
    Set Selenium Speed    value=${SELENIUM SPEED}
    Open Browser    browser=${BROWSER}    url=${URL}
Escrever username 
    Input Text    locator=${INPUT_USERNAME}    text=${USERNAME}
Escrever password
    Input Text    locator=${INPUT_PASSWORD}    text=${PASSWORD}
Entrar no site
    Click Button    locator=submit
Capturar mensagem de erro 
    Wait Until Element Is Visible    id=error    timeout=5s
    ${mensagem} =    Get Text    id=error
    Log To Console    \nMensagem capturada: ${mensagem} 
    should be equal    ${mensagem}    Your username is invalid! 

Capturar mensagem de sucesso
    Wait Until Location Contains    logged-in-successfully    timeout=10s
    ${titulo}=      Get Text    css=h1.post-title
    ${mensagem}=    Get Text    css=div.post-content strong
    Log To Console    \nMensagem capturada: ${titulo} - ${mensagem}
    Should Be Equal    ${titulo}    Logged In Successfully
    Should Contain     ${mensagem}    Congratulations ${USERNAME}
    Should Contain     ${mensagem}    successfully logged in
    Element Should Be Visible    link=Log out

Fazer logout
    Click Link    link=Log out
    Wait Until Location Contains    practice-test-login    timeout=10s

*** Test Cases ***
TC01 - Acessar site e logar
    Abrindo o navegador e acessar site
    Escrever username
    Escrever password
    Entrar no site
    Capturar mensagem de sucesso
    Fazer logout
TC02 - Acessar site e logar com usuário inválido
    Abrindo o navegador e acessar site
    Input Text    locator=username    text=invalid_user
    Escrever password
    Entrar no site
    Capturar mensagem de erro 

