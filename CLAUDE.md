# Endzone Customer — Project Instructions

## Project Overview

Nueva aplicación móvil en Flutter para clientes (Customer App). Usa el mismo backend Go
que la app web Angular y la app móvil Flutter existente, pero con endpoints separados bajo
el namespace `/customer` y acceso restringido por rol.

## Tech Stack

- **Backend:** Go + Postgres
- **App nueva:** Flutter (Customer App)
- **App web existente:** Angular (referencia de negocio)
- **App móvil existente:** Flutter (referencia de patrones y diseño)

## Contexto del proyecto — LEER SIEMPRE

Al iniciar cada sesión, lee el archivo `.claude/context/project-map.md` si existe.
Este archivo contiene el mapa actualizado del proyecto: endpoints existentes, modelos,
patrones de autenticación, design system y qué falta por construir.

Si el archivo no existe aún, sugiere al usuario ejecutar el skill `repo-extractor`
antes de comenzar cualquier tarea de desarrollo.

## Skills disponibles — cuándo usar cada uno

| Skill | Cuándo usarlo |
|---|---|
| `repo-extractor` | Al clonar un repo nuevo o cuando el contexto está desactualizado |
| `customer-api-architect` | Al crear endpoints Go + modelos Flutter |
| `flutter-ui-architect` | Al crear pantallas, widgets o design system en Flutter |
| `security-rbac-engineer` | Al implementar auth, JWT, roles o proteger rutas |
| `api-sync-specialist` | Al agregar campos a DB y sincronizar Go + Swagger + Flutter |

## Key Conventions

- Todos los endpoints de la Customer App viven bajo `/customer`
- El `customer_id` siempre viene del JWT — nunca de params o body
- Structs Go en `PascalCase`, tags JSON en `snake_case`, modelos Dart en `camelCase`
- Toda query a Postgres filtra por `customer_id`
- Toda pantalla Flutter usa `AppColors`, `AppSpacing` y `AppTextStyles` — sin valores hardcodeados

## Out of Scope

- No modificar endpoints existentes que usa la app Angular sin avisar
- No cambiar el sistema de autenticación del backend sin pasar por `security-rbac-engineer`
- No crear colores, fuentes ni espaciados nuevos fuera del design system
