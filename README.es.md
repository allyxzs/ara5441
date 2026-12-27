# 🧸 ARA 5441 · Organizador · Juguetes Educativos

[![CI](https://github.com/allyxzs/ara5441/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5441/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5441/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5441/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5441/)

## Acerca de
Agente local-first y trilingüe para **Juguetes Educativos** en el rol de **Organizador**. Organiza invitados, confirmaciones, mesas y responsabilidades.

- 🧸 Fundamentos de juguetes educativos
- 🧸 Plan semanal de juguetes educativos
- 🧸 Lista de verificación de juguetes educativos
- 🧸 Notas de juguetes educativos

## Captura
![ARA 5441 screenshot](docs/screenshot.png)

## Demostración
![ARA 5441 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Ningún dato de niños sale de este dispositivo; contenido educativo según seguridad infantil.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5441.cr` with specs in `spec/ara5441_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
