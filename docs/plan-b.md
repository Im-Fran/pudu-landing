# Plan B

Si en la demo el CI o el CD fallan o se demoran, se muestra una ejecución exitosa ya guardada.

## Enlaces

- **CD exitoso en `main`:** https://github.com/Im-Fran/pudu-landing/actions/runs/47727387207
- **Lista de ejecuciones del CD:** https://github.com/Im-Fran/pudu-landing/actions/workflows/cd.yml
- **Lista de ejecuciones del CI:** https://github.com/Im-Fran/pudu-landing/actions/workflows/ci.yml
- **PR fusionado de ejemplo (CI en verde, aprobación y merge):** _completar con el enlace del PR #… que se use como respaldo_

## Capturas

Guardar las capturas en `docs/img/` y enlazarlas aquí:

| Qué muestra | Archivo |
|---|---|
| CI en verde: `lint`, `test`, `audit`, `docker-build` | `docs/img/ci-verde.png` _(pendiente)_ |
| Merge bloqueado por check en rojo (evidencia de la Persona 4) | `docs/img/merge-bloqueado.png` _(pendiente)_ |
| CD exitoso (run 47727387207) y su *Summary* | `docs/img/cd-exitoso.png` _(pendiente)_ |
| Producción con banner y versión en el pie | `docs/img/produccion.png` _(pendiente)_ |

## Cómo usarlo en la demo

1. Decir que el pipeline es el mismo y mostrar el enlace del run exitoso.
2. Abrir el *Summary* del CD: URL, versión, imagen y tag.
3. Mostrar la URL de producción y el pie con la versión.
