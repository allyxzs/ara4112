# 🐠 ARA 4112 · Cuidador · Peixes e aquários

[![CI](https://github.com/allyxzs/ara4112/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4112/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4112/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4112/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4112/)

## Sobre
Agent de cuidado pet local-first e trilíngue para **Peixes e aquários** no papel de **Cuidador**. Cuidado diário: checklist, observações e sinais de atenção.

- 🐠 Teste da água
- 🐠 Troca parcial de água
- 🐠 Conferir o filtro
- 🐠 Medida da ração

## Print
![ARA 4112 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4112 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: dados do pet e do tutor ficam no seu navegador (localStorage), sem contas e sem rastreamento. Conteúdo de saúde é educativo e não substitui veterinário.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4112.cr` with specs in `spec/ara4112_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
