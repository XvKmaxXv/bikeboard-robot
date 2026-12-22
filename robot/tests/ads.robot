*** Settings ***
Documentation     Suite de testes para cadastro de anúncios de bicicletas.


Resource          ../resources/base.resource

Test Setup        Begin Web Test
Test Teardown     End Web Test


*** Test Cases ***
deve cadastrar um anúncio com sucesso
    [Tags]    CAD0001 success    smoke
    
    Ad Creation Mock    ${MY_BIKE}

    Click Advertise Link
    Fill Ad Form              ${MY_BIKE}
    Submit Ad Form

    Wait For Elements State     h3 >> text=Anúncio Enviado com Sucesso!    visible
    
    Wait For Elements State     text=Obrigado por escolher o BikeBoard para anunciar sua bicicleta    visible
    Wait For Elements State     text=Seu anúncio foi enviado para nossa equipe de moderação    visible

deve exibir erro em cada campo obrigatório quando o formulário é enviado vazio
    [Tags]    CAD0002   validation
    Click Advertise Link
    Submit Ad Form

    @{Alerts}=    Create List
    ...    Título deve ter pelo menos 10 caracteres
    ...    Descrição deve ter pelo menos 30 caracteres
    ...    Marca é obrigatória
    ...    Modelo é obrigatório
    ...    Preço mínimo é R$ 100
    ...    Nome é obrigatório
    ...    WhatsApp inválido (formato: 11999999999)

    FOR    ${msg}    IN    @{Alerts}
        Wait For Elements State     text=${msg}    visible
    END

não deve cadastrar quando o WhatsApp tem formato inválido
    [Tags]    CAD0003   validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    whatsapp=1111
    
    Click Advertise Link
    Fill Ad Form       ${TestData}
    Submit Ad Form

    Wait For Elements State     text=WhatsApp inválido (formato: 11999999999)    visible

não deve cadastrar quando o WhatsApp tem menos de 10 dígitos
    [Tags]    CAD0004   validation
     ${TestData}=    Create Dictionary   &{MY_BIKE}    whatsapp=119999999
    
    Click Advertise Link
    Fill Ad Form       ${TestData}
    Submit Ad Form

    Wait For Elements State     text=WhatsApp deve ter 10 ou 11 dígitos    visible

não deve cadastrar quando a descrição tem menos de 30 caracteres
    [Tags]    CAD0005   validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    description=Bike muito bonita!
    
    Click Advertise Link
    Fill Ad Form       ${TestData}
    Submit Ad Form

    Wait For Elements State     text=Descrição deve ter pelo menos 30 caracteres    visible

não deve cadastrar quando o preço é menor que R$ 100
    [Tags]    CAD0006   validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    price=99
    
    Click Advertise Link
    Fill Ad Form       ${TestData}
    Submit Ad Form

    Wait For Elements State     text=Preço mínimo é R$ 100    visible
