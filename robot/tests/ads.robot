*** Settings ***
Documentation     Suite de testes para cadastro de anúncios de bicicletas.

Resource          ../resources/base.resource

Test Setup        Begin Web Test
Test Teardown     End Web Test


*** Test Cases ***
Deve cadastrar um anúncio com sucesso
    [Tags]    CAD0001    success    smoke
    Ad Creation Mock    ${MY_BIKE}

    Click Advertise Link
    Fill Ad Form    ${MY_BIKE}
    Submit Ad Form

    Verify Ad Created

Deve exibir erro em cada campo obrigatório quando o formulário é enviado vazio
    [Tags]    CAD0002    validation
    Click Advertise Link
    Submit Ad Form

    @{Alerts}=    Create List
    ...    Título deve ter pelo menos 10 caracteres
    ...    Descrição deve ter pelo menos 30 caracteres
    ...    Marca é obrigatória
    ...    Modelo é obrigatório
    ...    Preço mínimo é R$ 100
    ...    Ano é obrigatório
    ...    Nome é obrigatório
    ...    WhatsApp inválido (formato: 11999999999)

    FOR    ${msg}    IN    @{Alerts}
        Wait For Elements State    text=${msg}    visible
    END

Não deve cadastrar quando o WhatsApp tem formato inválido
    [Tags]    CAD0003    validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    whatsapp=1111

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Wait For Elements State    text=WhatsApp inválido (formato: 11999999999)    visible

Não deve cadastrar quando o WhatsApp tem menos de 10 dígitos
    [Tags]    CAD0004    validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    whatsapp=119999999

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Wait For Elements State    text=WhatsApp deve ter 10 ou 11 dígitos    visible

Não deve cadastrar quando a descrição tem menos de 30 caracteres
    [Tags]    CAD0005    validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    description=Bike muito bonita!

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Wait For Elements State    text=Descrição deve ter pelo menos 30 caracteres    visible

Não deve cadastrar quando o preço é menor que R$ 100
    [Tags]    CAD0006    validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    price=99

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Alert Message    Preço (R$) *    Preço mínimo é R$ 100

Não deve cadastrar quando o título passa de 80 caracteres
    [Tags]    CAD0007    validation
    ${title}=    Evaluate    'a' * 81
    ${TestData}=    Create Dictionary    &{MY_BIKE}    title=${title}

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Alert Message    Título do Anúncio *    Título deve ter no máximo 80 caracteres

Não deve cadastrar quando o título tem caracteres especiais
    [Tags]    CAD0008    validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    title=Caloi Cross 1994 - clássica e conservada$

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Alert Message    Título do Anúncio *    Título contém caracteres inválidos

Não deve cadastrar quando a descrição passa de 800 caracteres
    [Tags]    CAD0009    validation
    ${description}=    Evaluate    'a' * 801
    ${TestData}=    Create Dictionary    &{MY_BIKE}    description=${description}

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Alert Message    Descrição Detalhada *    Descrição muito longa (máximo 800 caracteres)

Não deve cadastrar quando o preço passa de R$ 100 mil
    [Tags]    CAD0010    validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    price=${100001}

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Alert Message    Preço (R$) *    Preço máximo é R$ 100.000

Não deve cadastrar quando o ano é anterior a 1980
    [Tags]    CAD0011    validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    year=${1979}

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Alert Message    Ano de Fabricação *    Ano mínimo é 1980

Não deve cadastrar quando o ano é posterior ao ano que vem
    [Tags]    CAD0012    validation
    ${currentYear}=    Evaluate    datetime.date.today().year    datetime
    ${invalidYear}=    Evaluate    ${currentYear} + 2
    ${maxYear}=    Evaluate    ${currentYear} + 1
    ${TestData}=    Create Dictionary    &{MY_BIKE}    year=${invalidYear}

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Alert Message    Ano de Fabricação *    Ano máximo é ${maxYear}

Não deve cadastrar quando o nome tem números
    [Tags]    CAD0013    validation
    ${TestData}=    Create Dictionary    &{MY_BIKE}    sellerName=Matheus Peyerl 666

    Click Advertise Link
    Fill Ad Form    ${TestData}
    Submit Ad Form

    Alert Message    Seu Nome *    Nome deve conter apenas letras

Deve cadastrar com uma marca fora da lista ("Outra")
    [Tags]    CAD0014    success
    Ad Creation Mock    ${MY_BIKE}

    Click Advertise Link
    Fill Ad Form    ${MY_BIKE}
    Fill Other Brand    MatheusBike
    ${promise}=    Promise To    Wait For Request    matcher=**/anuncios
    Submit Ad Form

    ${body}=    Get Request Body    ${promise}
    Should Be Equal    ${body}[marca]    MatheusBike
    Verify Ad Created

Deve enviar o ano como número e o WhatsApp só com dígitos
    [Tags]    CAD0015    success
    Ad Creation Mock    ${MY_BIKE}

    Click Advertise Link
    Fill Ad Form    ${MY_BIKE}
    ${promise}=    Promise To    Wait For Request    matcher=**/anuncios
    Submit Ad Form

    ${body}=    Get Request Body    ${promise}
    Should Be Equal    ${body}[anoFabricacao]    ${1994}
    Should Be Equal    ${body}[whatsapp]    11930091001
    Should Be Equal    ${body}[preco]    ${1800}
    Verify Ad Created

Deve formatar o preço e o WhatsApp enquanto o usuário digita
    [Tags]    CAD0016    mask
    Click Advertise Link
    Fill Ad Form    ${MY_BIKE}

    Field Value    Preço (R$) *    1.800
    Field Value    WhatsApp *    (11) 93009-1001

Deve avisar quando a API falha ao criar o anúncio
    [Tags]    CAD0017    api
    Ad Creation Error Mock

    Click Advertise Link
    Fill Ad Form    ${MY_BIKE}
    Submit Ad Form

    Wait For Elements State    text=Erro interno do servidor    visible
    Wait For Elements State    text=Tente novamente em alguns minutos    visible
    Get Url    *=    /cadastrar
    Wait For Elements State    button >> text=Publicar Anúncio    enabled

Deve mostrar a mensagem da API quando ela recusa o anúncio
    [Tags]    CAD0018    api
    Ad Rejection Mock    Já existe um anúncio com este título

    Click Advertise Link
    Fill Ad Form    ${MY_BIKE}
    Submit Ad Form

    Wait For Elements State    text=Já existe um anúncio com este título    visible
    Wait For Elements State    text=Verifique os dados e tente novamente    visible
    Get Url    *=    /cadastrar
    Wait For Elements State    button >> text=Publicar Anúncio    enabled
