*** Settings ***
Library           Browser    jsextension=${EXECDIR}/robot/resources/mocks/ads.js
Resource          ./actions/ads.resource
Resource          ./fixtures/bike.resource
Variables         ./env.py

*** Keywords ***
Begin Web Test
    [Documentation]    Navega para a página inicial e verifica o título.
    New Browser    ${BROWSER}    headless=Yes
    
    New Context    viewport={'width': 1920, 'height': 1080}
    
    New Page       ${BASE_URL}
    Get Title    *=    BikeBoard

End Web Test
    [Documentation]    Tira um screenshot e fecha o contexto do navegador
    Take Screenshot
    
    Close Context
