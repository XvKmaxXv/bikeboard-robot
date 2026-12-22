# BikeBoard: testes E2E com Robot Framework

![E2E Tests](https://github.com/XvKmaxXv/bikeboard-robot/actions/workflows/e2e-tests.yml/badge.svg?branch=main)
![Robot Framework](https://img.shields.io/badge/Robot%20Framework-000000?style=flat-square&logo=robotframework&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)

Automação de **testes E2E** com Robot Framework e Browser Library para o BikeBoard, uma plataforma de classificados para compra e venda de bicicletas.

> Projeto de estudo desenvolvido no curso **[One Click Testing](https://www.udemy.com/course/one-click-testing)** (Udemy). A aplicação testada e a base do projeto vêm do curso; a automação foi feita por mim. A mesma aplicação também está automatizada com Playwright e Cypress (ver [Outras versões](#outras-versões)).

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
| serve | Servidor estático da aplicação |

## Cenários cobertos

**6 testes E2E** do cadastro de anúncio. A aplicação não tem back-end, então as respostas da API são simuladas por uma extensão JavaScript da Browser Library.

| Funcionalidade | Cenários |
| --- | --- |
| Cadastro de anúncio | Cadastro com sucesso · todos os campos obrigatórios vazios · WhatsApp com formato inválido · WhatsApp com menos de 10 dígitos · descrição com menos de 30 caracteres · preço abaixo de R$ 100 |

## Estrutura do projeto

```
bikeboard-robot/
├── robot/
│   ├── tests/
│   │   └── ads.robot      # Cadastro de anúncio
│   └── resources/
│       ├── actions/       # Keywords do cadastro
│       ├── mocks/         # Respostas simuladas da API (JavaScript)
│       ├── base.resource  # Abrir e fechar o navegador
│       └── env.py         # Variáveis lidas do .env
├── src/                   # Build da aplicação (vem do curso)
├── .github/workflows/     # Pipeline de CI
├── requirements.txt
├── package.json           # Só para servir a aplicação
└── .env.example
```

## Como rodar

### Pré-requisitos

- [Python](https://www.python.org/) 3.13
- [Node.js](https://nodejs.org/) 22 ou superior
- [Yarn](https://yarnpkg.com/)

### Instalação

```bash
git clone https://github.com/XvKmaxXv/bikeboard-robot.git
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

# Outro navegador
robot -d ./logs -v BROWSER:firefox robot/tests
```

O relatório fica em `logs/report.html`.

### Variáveis de ambiente

| Variável | Descrição | Exemplo |
| --- | --- | --- |
| `BASE_URL` | URL da aplicação | `http://localhost:3000` |

## CI/CD

Os testes rodam no **GitHub Actions** a cada push e pull request na `main`. Pela aba **Actions** também dá para rodar manualmente e escolher o navegador (Chromium, Firefox ou WebKit). O `report.html` e o `log.html` de cada execução ficam disponíveis como artefato.

## Boas práticas aplicadas

- **Keywords reaproveitáveis** em arquivos `.resource`: os testes chamam `Fill Ad Form` e `Submit Ad Form` em vez de repetir seletores
- **Mock da API** com uma extensão JavaScript da Browser Library (`page.route`), já que a aplicação não tem back-end
- **Massa de dados** num dicionário, com variações por cenário
- **Tags** para rodar grupos de testes (`--include validation`)
- URL da aplicação fora do código, lida do `.env`

## Além do curso

_Em construção._

## Outras versões

_Em construção._

---

Feito por **Matheus Peyerl** · [LinkedIn](https://www.linkedin.com/in/matheus-peyerl) · [GitHub](https://github.com/XvKmaxXv)
