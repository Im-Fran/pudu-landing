# Plan B

Si en la demo el CI o el CD fallan o se demoran, se muestra una ejecución exitosa ya guardada.

## Enlaces

- **CD exitoso en `main`:** https://github.com/Im-Fran/pudu-landing/actions/runs/48430461810 (merge del PR #12, versión `9dfb6c3`, tag `v1.0.9`)
- **Lista de ejecuciones del CD:** https://github.com/Im-Fran/pudu-landing/actions/workflows/cd.yml
- **Lista de ejecuciones del CI:** https://github.com/Im-Fran/pudu-landing/actions/workflows/ci.yml
- **PR fusionado de ejemplo (CI en verde, aprobación y merge):** https://github.com/Im-Fran/pudu-landing/pull/12

## Capturas

Capturas guardadas en `docs/img/`:

| Qué muestra | Archivo |
|---|---|
| CI en verde: `lint`, `test`, `audit`, `docker-build`, `trivy` (PR #13) | [![CI en verde](img/ci-verde.png)](img/ci-verde.png) |
| Merge bloqueado: falta la aprobación requerida aunque los checks pasen (PR #9) | [![Merge bloqueado](img/merge-bloqueado.png)](img/merge-bloqueado.png) |
| CD exitoso (run 48430461810) y su *Summary* | [![CD exitoso](img/cd-exitoso.png)](img/cd-exitoso.png) |
| Producción con banner y versión en el pie | `docs/img/produccion.png` _(pendiente)_ |

## Cómo usarlo en la demo

1. Decir que el pipeline es el mismo y mostrar el enlace del run exitoso.
2. Abrir el *Summary* del CD: URL, versión, imagen y tag.
3. Mostrar la URL de producción y el pie con la versión.
