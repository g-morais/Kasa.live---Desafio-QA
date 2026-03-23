# Desafio Técnico QA — Automação de Testes Kasa.live

## 📌 Descrição

Este repositório contém a solução do desafio técnico de QA, incluindo:

- Documentação funcional
- Cenários BDD
- Automação de testes end-to-end

A automação foi desenvolvida utilizando **Playwright + TypeScript**, seguindo o padrão **Page Object Model**, com cobertura das principais funcionalidades da aplicação.

---

## 📂 Estrutura do projeto

```txt
kasa_live/
│
├─ docs/
│   ├─ functional-spec.md
│   ├─ progress-report.md
│
├─ features/
│   ├─ calendario.feature
│   ├─ favoritos.feature
│   ├─ header.feature
│   ├─ melhoresMomentos.feature
│   ├─ partidas.feature
│
├─ automation/
│   ├─ pages/
│   ├─ tests/
│   ├─ fixtures/
│   ├─ utils/
│   ├─ playwright.config.ts
│   ├─ package.json
│
└─ README.md


---
```

## ✅ Funcionalidades automatizadas

Os testes automatizados cobrem:

- Login
- Filtros do header
- Partidas
- Favoritos
- Calendário
- Melhores momentos

Total de cenários automatizados: **32+**

---

## ⚙️ Tecnologias utilizadas

- Node.js
- TypeScript
- Playwright
- Page Object Model
- BDD (Gherkin)

---

## 📋 Pré-requisitos

Antes de executar o projeto, é necessário ter instalado:

- Node.js (versão 18 ou superior)
- npm

Verificar versões:


node -v
npm -v


---

## 📦 Instalação

### Acesse a pasta da automação:


cd automation


### Instale as dependências:


npm install


### Instale os navegadores do Playwright:


npx playwright install


---

## ▶️ Executar os testes

### Rodar todos os testes:


npx playwright test


### Rodar com interface visual:


npx playwright test --ui


### Rodar um arquivo específico:


npx playwright test tests/favoritos.spec.ts


### Rodar uma pasta:


npx playwright test tests/header


---

## 📊 Relatório de testes

### Após a execução dos testes, abrir relatório HTML:


npx playwright show-report


---

## 🧪 Padrão utilizado

### A automação segue:

- Page Object Model
- Separação por funcionalidade
- Testes independentes
- BeforeEach para setup
- Validações com expect
- Seletores por role / text / data-cy sempre que possível

---

## 📄 Documentação

### Documentação disponível em:


docs/


Contém:

- Especificação funcional : descrevendo as funcionalidades do sistema

Features/

Contém:

- Documentação Técnica de testes: BDD em gherkin

---

## 📝 Observações

- Para evitar interferência entre cenários, os testes foram configurados para execução sequencial.
- O paralelismo foi desativado para garantir consistência dos resultados.
- Foi priorizada cobertura funcional das principais telas
- O projeto foi organizado visando legibilidade e manutenção
- Timeout fixo foi evitado sempre que possível

---

# 👤 Autor 

Guilherme Morais
Desafio técnico desenvolvido para processo seletivo de QA.