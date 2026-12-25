# BikeBoard: testes E2E com Robot Framework

![E2E Tests](https://github.com/matheus-peyerl/bikeboard-robot/actions/workflows/e2e-tests.yml/badge.svg?branch=main)
![Robot Framework](https://img.shields.io/badge/Robot%20Framework-000000?style=flat-square&logo=robotframework&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Prettier](https://img.shields.io/badge/Prettier-F7B93E?style=flat-square&logo=prettier&logoColor=black)

Automação de **testes E2E** com Robot Framework e Browser Library para o BikeBoard, uma plataforma de classificados para compra e venda de bicicletas.

> Projeto de estudo desenvolvido no curso **[One Click Testing](https://www.udemy.com/course/one-click-testing)** , do **Fernando Papito** (Udemy). A aplicação testada e a base do projeto vêm do curso; a automação foi feita por mim. A mesma aplicação também está automatizada com Playwright e Cypress (ver [Outras versões](#outras-versões)).

## Sumário

- [Stack](#stack)
- [Cenários cobertos](#cenários-cobertos)
- [Estrutura do projeto](#estrutura-do-projeto)
- [Como rodar](#como-rodar)
- [CI/CD](#cicd)
- [Boas práticas aplicadas](#boas-práticas-aplicadas)
- [Além do curso](#além-do-curso)
- [Outras versões](#outras-versões)

## Stack

| Ferramenta | Uso |
| --- | --- |
| Robot Framework | Escrita dos testes em keywords |
| Browser Library | Automação do navegador (usa o Playwright por baixo) em Chromium, Firefox e WebKit |
| Python | Ambiente de execução dos testes |
| python-dotenv | Configuração por variáveis de ambiente |
| Prettier | Formatação dos arquivos JavaScript, conferida no CI |
| serve | Servidor estático da aplicação |

## Cenários cobertos

**23 testes E2E**. A aplicação não tem back-end, então as respostas da API são simuladas por uma extensão JavaScript da Browser Library.

| Funcionalidade | Testes | Cenários |
| --- | --- | --- |
| Cadastro de anúncio | 18 | Cadastro com sucesso · campos obrigatórios · limites de título, descrição, preço e ano · formato do nome e do WhatsApp · marca "Outra" · máscaras · dados enviados para a API · falha e recusa da API |
| Listagem de anúncios | 2 | Anúncios aprovados · lista vazia |
| Página não encontrada | 3 | Página 404 · voltar ao início · ir para os anúncios |

Cada teste tem um ID como tag (`CAD0001`, `BRD0001`, `PNF0001`…), o mesmo nas versões em Playwright e Cypress.

## Estrutura do projeto

```
bikeboard-robot/
├── robot/
│   ├── tests/
│   │   ├── ads.robot          # Cadastro de anúncio
│   │   ├── board.robot        # Listagem de anúncios
│   │   └── not_found.robot    # Página 404
│   └── resources/
│       ├── actions/           # Keywords (preencher, enviar, conferir)
│       ├── fixtures/          # Massa de dados
│       ├── mocks/             # Respostas simuladas da API (JavaScript)
│       ├── base.resource      # Abrir e fechar o navegador
│       └── env.py             # Variáveis lidas do .env
├── src/                       # Build da aplicação (vem do curso)
├── .github/workflows/         # Pipeline de CI
├── .vscode/settings.json      # Prettier como formatador no VS Code
├── requirements.txt
├── package.json               # Servir a aplicação e formatar o JavaScript
├── .prettierrc.json
└── .env.example
```

## Como rodar

### Pré-requisitos

- [Python](https://www.python.org/) 3.13
- [Node.js](https://nodejs.org/) 22 ou superior
- [Yarn](https://yarnpkg.com/)

### Instalação

```bash
git clone https://github.com/matheus-peyerl/bikeboard-robot.git
cd bikeboard-robot
yarn install
python -m venv .venv
source .venv/Scripts/activate   # Linux/macOS: source .venv/bin/activate
pip install -r requirements.txt
rfbrowser init
cp .env.example .env
```

### Testes

```bash
# Terminal 1: aplicação
yarn start

# Terminal 2: testes (com o ambiente virtual ativo)
robot -d ./logs robot/tests

# Só um cenário, pelo ID
robot -d ./logs --include CAD0015 robot/tests

# Outro navegador
robot -d ./logs -v BROWSER:firefox robot/tests
```

O relatório fica em `logs/report.html`.

### Formatação

```bash
# Formata os arquivos JavaScript, JSON e YAML
yarn format

# Só confere, sem alterar (o mesmo que o CI roda)
yarn format:check
```

### Variáveis de ambiente

| Variável | Descrição | Exemplo |
| --- | --- | --- |
| `BASE_URL` | URL da aplicação | `http://localhost:3000` |

## CI/CD

Os testes rodam no **GitHub Actions** a cada push e pull request na `main`. Antes dos testes, o pipeline confere a formatação com o Prettier: se algum arquivo estiver fora do padrão, o job falha. Pela aba **Actions** também dá para rodar manualmente e escolher o navegador (Chromium, Firefox ou WebKit). O `report.html` e o `log.html` de cada execução ficam disponíveis como artefato.

## Boas práticas aplicadas

- **Keywords reaproveitáveis** em arquivos `.resource`: os testes chamam `Fill Ad Form`, `Submit Ad Form`, `Alert Message` e `Field Value` em vez de repetir seletores
- **Browser Library importada num lugar só** (`base.resource`), já com a extensão dos mocks
- **Mock da API** com uma extensão JavaScript da Browser Library (`page.route`), simulando sucesso, recusa e falha
- **Conferência da requisição** com `Promise To` e `Wait For Request`, além do que aparece na tela
- **Massa de dados** num arquivo próprio (`fixtures/`), com variações por cenário
- **Datas calculadas no teste**, para o teste do ano máximo continuar certo nos próximos anos
- **IDs como tag**, para rodar um cenário pelo ID (`--include CAD0015`)
- **Prettier** nos arquivos JavaScript, com conferência no CI
- URL da aplicação fora do código, lida do `.env`

## Além do curso

O curso cobre 6 cenários do cadastro. Por conta própria, acrescentei:

- **17 cenários autorais**, com o resultado esperado tirado do comportamento de cada rota da aplicação
- **IDs por cenário** (`CAD0001`, `BRD0001`, `PNF0001`…), iguais nas versões em Playwright, Cypress e Robot Framework, usados como tag para rodar um teste pelo ID
- **Testes da listagem de anúncios e da página 404**, que o curso não cobre
- **Conferência dos dados enviados para a API**, além do que aparece na tela
- **Prettier** com conferência da formatação no CI

| ID | Cenário |
| --- | --- |
| CAD0007 | Não deve cadastrar quando o título passa de 80 caracteres |
| CAD0008 | Não deve cadastrar quando o título tem caracteres especiais |
| CAD0009 | Não deve cadastrar quando a descrição passa de 800 caracteres |
| CAD0010 | Não deve cadastrar quando o preço passa de R$ 100 mil |
| CAD0011 | Não deve cadastrar quando o ano é anterior a 1980 |
| CAD0012 | Não deve cadastrar quando o ano é posterior ao ano que vem |
| CAD0013 | Não deve cadastrar quando o nome tem números |
| CAD0014 | Deve cadastrar com uma marca fora da lista ("Outra") |
| CAD0015 | Deve enviar o ano como número e o WhatsApp só com dígitos |
| CAD0016 | Deve formatar o preço e o WhatsApp enquanto o usuário digita |
| CAD0017 | Deve avisar quando a API falha ao criar o anúncio |
| CAD0018 | Deve mostrar a mensagem da API quando ela recusa o anúncio |
| BRD0001 | Deve listar os anúncios aprovados |
| BRD0002 | Deve mostrar o estado vazio quando não há anúncios |
| PNF0001 | Deve mostrar a página 404 em uma rota inexistente |
| PNF0002 | Deve voltar ao início a partir da página 404 |
| PNF0003 | Deve ir para os anúncios a partir da página 404 |

## Outras versões

A mesma aplicação, com os mesmos 23 testes e os mesmos IDs, automatizada com três ferramentas:

| | [Playwright](https://github.com/matheus-peyerl/bikeboard-playwright) | [Cypress](https://github.com/matheus-peyerl/bikeboard-cypress) | [Robot Framework](https://github.com/matheus-peyerl/bikeboard-robot) |
| --- | --- | --- | --- |
| Linguagem dos testes | JavaScript | JavaScript | Keywords (mocks em JavaScript) |
| Navegadores a cada push | Chromium, Firefox e WebKit | Chrome | Chromium |
| Outros navegadores | — | Firefox e Edge, na execução manual | Firefox e WebKit, na execução manual |
| Mock da API | `page.route` | `cy.intercept` | `page.route` via extensão JavaScript |
| Reaproveitamento | Funções de ação | Comandos customizados | Keywords em `.resource` |
| Subir a aplicação | `webServer` no config | `start-server-and-test` | Passo no workflow (`wait-on`) |
| Conferir a requisição | `waitForRequest` | `cy.wait('@alias')` | `Promise To` + `Wait For Request` |
| Texto exato | `{ exact: true }` | regex `/^…$/` | `text="…"` |
| Rodar um ID | `--grep @CAD0015` | `--expose grepTags=@CAD0015` (plugin `@cypress/grep`) | `--include CAD0015` |
| Linhas de código de teste | 492 | 337 | 455 |

### O que a comparação mostrou

- **Cypress** precisou de menos código para os mesmos cenários, porque o `cy.intercept` guarda a requisição pelo nome do mock e dispensa preparar a captura antes da ação.
- **Playwright** foi o único a rodar os 3 navegadores a cada push sem configuração extra, e o único que sobe a aplicação sozinho pelo próprio config.
- **Robot Framework** usa o Playwright por baixo, mas pede uma extensão em JavaScript para os mocks, e a lista de marcas precisou ser escolhida pelo clique na lista visível: a lista escondida some quando a opção "Outra" é escolhida e trava o `Select Options By`.

---

Feito por **Matheus Peyerl** · [LinkedIn](https://www.linkedin.com/in/matheus-peyerl) · [GitHub](https://github.com/matheus-peyerl)
