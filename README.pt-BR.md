# 🧪 ARA 5544 · Curador · Qualidade da Água

[![CI](https://github.com/allyxzs/ara5544/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5544/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5544/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5544/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5544/)

## Sobre
Agent local-first e trilíngue para **Qualidade da Água** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 🧪 Fundamentos de qualidade da água
- 🧪 Plano semanal de qualidade da água
- 🧪 Checklist de qualidade da água
- 🧪 Notas de qualidade da água

## Print
![ARA 5544 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5544 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5544.cr` with specs in `spec/ara5544_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
