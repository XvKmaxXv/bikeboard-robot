*** Keywords ***
Click Advertise Link
    [Documentation]    Clica no link para anunciar e verifica se a página correta foi carregada.
    Click    a >> text=Anunciar Grátis
    Wait For Elements State    h3 >> text=Anunciar Bicicleta    visible

Fill Ad Form
    [Arguments]    ${Bike}
    [Documentation]    Preenche o formulário de anúncio com os dados fornecidos.
    Fill Text    label:has-text("Título do Anúncio *") >> .. >> input    ${Bike.title}
    Fill Text    label:has-text("Descrição Detalhada *") >> .. >> textarea    ${Bike.description}
    Select Options By    select    text    ${Bike.brand}
    Fill Text    label:has-text("Modelo *") >> .. >> input    ${Bike.model}
    Fill Text    label:has-text("Preço (R$) *") >> .. >> input    ${Bike.price}
    Fill Text    label:has-text("Ano de Fabricação *") >> .. >> input    ${Bike.year}
    Fill Text    label:has-text("Seu Nome *") >> .. >> input    ${Bike.sellerName}
    Fill Text    label:has-text("WhatsApp *") >> .. >> input    ${Bike.whatsapp}

Fill Other Brand
    [Arguments]    ${brand}
    [Documentation]    Escolhe a opção "Outra" na lista de marcas e digita a marca no campo que aparece.
    Click    role=combobox
    Click    role=option[name="Outra"]
    Wait For Elements State    input[placeholder="Digite o nome da marca"]    visible
    Fill Text    input[placeholder="Digite o nome da marca"]    ${brand}

Submit Ad Form
    [Documentation]    Clica no botão para submeter o formulário de anúncio.
    Click    button >> text=Publicar Anúncio

Alert Message
    [Arguments]    ${label}    ${message}
    [Documentation]    Confere a mensagem de erro que aparece embaixo do campo.
    Get Text    label:has-text("${label}") >> .. >> p.alert-message    ==    ${message}

Field Value
    [Arguments]    ${label}    ${value}
    [Documentation]    Confere o valor escrito dentro do campo.
    Get Property    label:has-text("${label}") >> .. >> input    value    ==    ${value}

Get Request Body
    [Arguments]    ${promise}
    [Documentation]    Espera a requisição prometida e devolve o corpo dela (já vem como dicionário).
    ${request}=    Wait For    ${promise}
    RETURN    ${request}[postData]

Verify Ad Created
    [Documentation]    Confere a tela de sucesso do cadastro.
    Wait For Elements State    h3 >> text=Anúncio Enviado com Sucesso!    visible
    Wait For Elements State    text=Obrigado por escolher o BikeBoard para anunciar sua bicicleta    visible
    Wait For Elements State    text=Seu anúncio foi enviado para nossa equipe de moderação    visible
