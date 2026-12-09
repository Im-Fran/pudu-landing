# Guion de la demostración (10 minutos)

Demostración en vivo del flujo completo: cambio → PR → CI → aprobación → merge → CD → producción.

> Los responsables de cada bloque son una **propuesta basada en la parte de cada integrante**; el grupo puede ajustarlos.

## Antes de empezar (5 min antes)

- Abrir `https://pudu-landing.onrender.com` y `/healthz` para despertar Render (el plan gratis se duerme a los 15 min; `keep-warm.yml` ayuda, pero se comprueba igual).
- Confirmar que `main` tiene `banner.enabled: false` en `src/config.js` y que la landing **no** muestra el banner.
- Tener lista la rama `feature/demo-banner` (o crearla en vivo) y dos cuentas de GitHub abiertas: quien sube el cambio y quien aprueba (la protección exige que apruebe **otra persona** distinta a quien hizo el último push).
- Plan B abierto en otra pestaña: `docs/plan-b.md`.

## Minuto a minuto

| Min | Bloque | Quién habla | Qué se muestra / pestañas |
|---|---|---|---|
| 0:00–1:00 | **Contexto** (1 min) | Emilio Arrué | Pestaña 1: landing en producción. Qué es Pudú Games, qué pide la Evaluación 2 (de la arquitectura a producción) y qué vamos a mostrar. |
| 1:00–2:30 | **Repo** (1,5 min) | Francisco Solís | Pestaña 2: repo en GitHub. `README.md` con el diagrama del pipeline, `Dockerfile`, carpeta `.github/workflows/`, y Settings → Branches (protección de `main`). |
| 2:30–4:00 | **Cambio y PR** (1,5 min) | Gabriela Gonzalez | Editor/GitHub: en `feature/demo-banner` cambiar `banner.enabled` a `true` en `src/config.js`, commit `feat: activa el banner de la nueva temporada`, abrir PR con la plantilla. |
| 4:00–6:00 | **CI en vivo** (2 min) | Jesus Cornejo (con Catalina Beas para `docker-build`) | Pestaña PR → Checks: `lint`, `test`, `audit`, `docker-build` (y `trivy`, que solo informa). Explicar la prueba de humo: `/healthz` y usuario no root. |
| 6:00–7:00 | **Aprobación y merge** (1 min) | Francisco Solís | Mostrar el merge bloqueado hasta tener 1 aprobación; la otra persona aprueba; *Merge pull request*. |
| 7:00–9:00 | **Deploy** (2 min) | Tomas Rocha | Pestaña Actions → CD en ejecución, luego su *Summary* (URL, versión, imagen, tag). Pestaña de producción: recargar y ver banner + nueva versión en el pie. |
| 9:00–10:00 | **Cierre** (1 min) | Emilio Arrué | Resumen: rama → PR → CI → aprobación → CD → producción, costo $0; relación con la Eval. 1 (`docs/relacion-evaluacion-1.md`). |

## Pestañas a tener abiertas (en este orden)

1. Landing en producción (`https://pudu-landing.onrender.com`).
2. Repo: `https://github.com/Im-Fran/pudu-landing`.
3. Archivo `src/config.js` en la rama de la demo (para editar).
4. El PR (se abre en vivo).
5. Actions → CD.
6. `docs/plan-b.md` (por si algo falla).

## Si algo falla

- **El CI queda rojo o tarda:** pasar al Plan B (`docs/plan-b.md`) y mostrar la ejecución exitosa guardada.
- **Render dormido:** recargar la URL; la primera respuesta puede tardar. Por eso se despierta antes.
- **El CD no alcanza a terminar en 2 min:** mostrar el *Summary* de un CD anterior exitoso y volver a la URL al final.
- **Después de la demo:** desactivar `keep-warm` (Actions → Keep warm → "..." → Disable workflow) y dejar `banner.enabled` en `false` si se quiere restaurar.

## Ensayo

Un ensayo completo antes del **miércoles 9 a las 12:00** en la rama `ensayo/banner`. Se abre el PR para ver el CI en verde y **se cierra sin fusionar**: no hay merge, así que el CD no corre y `main` sigue con `banner.enabled: false`. Ojo: el ensayo no prueba el despliegue; esa parte se prueba solo con el CD real o con el run de respaldo.
