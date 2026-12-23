const JSON_HEADERS = { contentType: 'application/json' }

function toApiAd(bike, id) {
  return {
    id,
    titulo: bike.title,
    descricao: bike.description,
    marca: bike.brand,
    modelo: bike.model,
    preco: bike.price,
    anoFabricacao: bike.year,
    nomeVendedor: bike.sellerName,
    whatsapp: bike.whatsapp,
    status: 'aprovado',
    criadoEm: new Date().toISOString()
  }
}

async function AdCreationMock(page, testData) {
  await page.route('**/anuncios', async route => {
    if (route.request().method() !== 'POST') {
      return route.continue()
    }

    await route.fulfill({
      status: 201,
      ...JSON_HEADERS,
      body: JSON.stringify({
        sucesso: true,
        mensagem: 'Anúncio criado com sucesso!',
        anuncio: { ...toApiAd(testData, 1), status: 'em analise' }
      })
    })
  })
}

async function AdCreationErrorMock(page) {
  await page.route('**/anuncios', async route => {
    if (route.request().method() !== 'POST') {
      return route.continue()
    }

    await route.fulfill({
      status: 500,
      ...JSON_HEADERS,
      body: JSON.stringify({ sucesso: false, erro: 'Falha no banco de dados' })
    })
  })
}

async function AdRejectionMock(page, message) {
  await page.route('**/anuncios', async route => {
    if (route.request().method() !== 'POST') {
      return route.continue()
    }

    await route.fulfill({
      status: 200,
      ...JSON_HEADERS,
      body: JSON.stringify({ sucesso: false, erro: message })
    })
  })
}

async function BoardMock(page, bikes) {
  await page.route(
    url => url.pathname.endsWith('/anuncios'),
    route =>
      route.fulfill({
        status: 200,
        ...JSON_HEADERS,
        body: JSON.stringify({
          sucesso: true,
          anuncios: bikes.map((bike, i) => toApiAd(bike, i + 1))
        })
      })
  )
}

exports.__esModule = true
exports.AdCreationMock = AdCreationMock
exports.AdCreationErrorMock = AdCreationErrorMock
exports.AdRejectionMock = AdRejectionMock
exports.BoardMock = BoardMock
