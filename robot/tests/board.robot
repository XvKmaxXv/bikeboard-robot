*** Settings ***
Documentation     Suite de testes para a listagem de anúncios.

Resource          ../resources/base.resource

Test Setup        Begin Web Test
Test Teardown     End Web Test


*** Test Cases ***
Deve listar os anúncios aprovados
    [Tags]    BRD0001    board
    ${BIKES}=    Create List    ${MY_BIKE}
    Board Mock    ${BIKES}

    ${promise}=    Promise To    Wait For Request    matcher=request => request.url().includes('status=aprovado')
    Go To    ${BASE_URL}/board
    Wait For    ${promise}

    Wait For Elements State    text=${MY_BIKE.title}    visible
    Wait For Elements State    text=${MY_BIKE.brand} • ${MY_BIKE.model}    visible
    Wait For Elements State    text="${MY_BIKE.year}"    visible
    Wait For Elements State    text="1.800"    visible
    Wait For Elements State    text=${MY_BIKE.sellerName}    visible

Deve mostrar o estado vazio quando não há anúncios
    [Tags]    BRD0002    board
    ${EMPTY_LIST}=    Create List
    Board Mock    ${EMPTY_LIST}

    Go To    ${BASE_URL}/board

    Wait For Elements State    text=Nenhuma bicicleta encontrada    visible
    Click    a >> text=Seja o primeiro a anunciar
    Get Url    *=    /cadastrar
