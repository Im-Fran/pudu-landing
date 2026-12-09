# Guía de contribución

Todo cambio llega a `main` por pull request. `main` está protegida: no se puede hacer push directo.

## Flujo de ramas

- `main`: lo que está en producción. Cada merge despliega automáticamente.
- `feature/<tema>`: una rama por cambio, creada desde `main` actualizado (por ejemplo `feature/readme-contribucion`).
- `develop` es opcional; si el grupo la usa, también se integra a `main` por PR.

```bash
git checkout main && git pull
git checkout -b feature/<tema>
```

## Commits

Formato `tipo: descripción` en español, en imperativo y de menos de 72 caracteres.

| Tipo | Cuándo |
|---|---|
| `feat` | Cambio visible en la landing |
| `fix` | Corrección de un error |
| `docs` | README, guías, documentación |
| `build` | Dockerfile, nginx, compose |
| `ci` | Workflows de GitHub Actions |
| `test` | Pruebas |
| `chore` | Mantenimiento (configuración, dependencias) |

Commits pequeños, uno por idea. Cada integrante debe tener commits propios en el historial.

## Cómo abrir un pull request

1. Antes de subir, comprobar en local:
   ```bash
   npm ci
   npm run lint
   npm test
   npm run build
   ```
   Si se cambió Docker: `docker compose up --build` y `curl -f http://localhost:8080/healthz`.
2. Subir la rama y abrir un PR hacia `main`. Completar la plantilla (qué cambia, por qué, cómo probarlo).
3. Esperar que el CI quede en verde. Los checks `lint`, `test`, `audit`, `docker-build` y `trivy` son obligatorios y un check en rojo bloquea el merge.
4. Pedir revisión a **otro integrante**. Se exige 1 aprobación; quien subió el último commit no puede aprobar su propio PR.
5. Con la aprobación y el CI en verde, hacer el merge. Al fusionar corre el CD y se despliega a producción.

## Reglas

- No hay push directo a `main`.
- No se cambian los nombres de los jobs del CI (están ligados a la protección de `main`).
- Nunca se suben claves, tokens ni contraseñas. Los secretos viven solo en GitHub Secrets.
- Un merge a la vez: cada uno dispara un despliegue.
- Si el cambio toca contenido de la landing, el texto vive en `src/config.js`.

## Reportar problemas

Usar los issues del repositorio (hay plantillas para errores y mejoras).
