*** Settings ***
Documentation     Suite de testes para a página não encontrada (404).

Resource          ../resources/base.resource

Test Setup        Begin Web Test
Test Teardown     End Web Test


*** Test Cases ***
Deve mostrar a página 404 em uma rota inexistente
    [Tags]    PNF0001    not_found
    Go To    ${BASE_URL}/pagina-inexistente

    Wait For Elements State    text="404"    visible
    Wait For Elements State    text=Página Não Encontrada    visible
    Get Text    body    *=    /pagina-inexistente

Deve voltar ao início a partir da página 404
    [Tags]    PNF0002    not_found
    Go To    ${BASE_URL}/pagina-inexistente

    Click    a >> text=Voltar ao Início
    Get Url    ==    ${BASE_URL}/

Deve ir para os anúncios a partir da página 404
    [Tags]    PNF0003    not_found
    Go To    ${BASE_URL}/pagina-inexistente

    Click    a >> text=Ver Anúncios
    Get Url    ==    ${BASE_URL}/board
