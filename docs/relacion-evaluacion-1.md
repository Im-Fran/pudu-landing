# Relación con la Evaluación 1

La Evaluación 1 propuso una arquitectura para **Pudú Arena** (juego 5 contra 5 con servidor autoritativo) en AWS. La Evaluación 2 despliega la **landing** de Pudú Games con un pipeline CI/CD. Son cargas distintas, y por eso la infraestructura es distinta.

## Arquitectura de la Eval. 1 vs lo desplegado

| Aspecto | Evaluación 1 (propuesta) | Evaluación 2 (desplegado) |
|---|---|---|
| Qué se construye | Plataforma del juego: servidores de partida, emparejamiento, cuentas y datos | Landing estática de la empresa |
| Cómputo | Amazon GameLift sobre EC2 en São Paulo y Lima (VM, 1 proceso = 1 partida) | Contenedor Docker con nginx sin root (puerto 8080) |
| Backend | Serverless: Cognito, API Gateway, Lambda, DynamoDB, FlexMatch | No hay backend ni base de datos: archivos estáticos |
| Escalado | Autoescalado de la flota con la carga (44 + 6 instancias en punta de 10.000 jugadores) | Una instancia fija en Render Free; sin autoescalado |
| Despliegue | Infraestructura como código (planeada) | GitHub Actions: CI en PR, CD al fusionar; imagen en GHCR y deploy hook de Render |
| Latencia | < 80 ms p95 en Chile, Perú y Argentina | No es requisito de una landing estática; no se midió |
| Disponibilidad | SLA objetivo 99,5 % (cálculo en serie de los servicios) | Sin SLA: Render Free se duerme a los 15 min; se mitiga con `keep-warm` para la demo |
| Seguridad | IAM mínimo privilegio, KMS, cifrado en reposo, UDP firmado | Imagen sin root, `main` protegida, secretos solo en GitHub Secrets, escaneo Trivy de la imagen (check requerido: bloquea el merge si hay vulnerabilidades HIGH o CRITICAL con parche) |
| Respaldo y recuperación | RPO 5 min, RTO 15 min / 1 h | Revertir redesplegando el SHA anterior (ver `docs/despliegue.md`) |
| Costo mensual | ≈ USD 4.373 (AWS Pricing Calculator); ≈ USD 5.980 con nuestro perfil de carga; presupuesto USD 5.000 | **$0** (GitHub Actions y GHCR gratis en repos públicos; Render Free) |

## Justificación de las diferencias

**Alcance.** La Evaluación 2 pide llevar una arquitectura a producción con un pipeline. La landing es la parte pública y estática de Pudú Games; no necesita servidores de partida ni base de datos. Lo que se demuestra es el proceso (rama, PR, CI, aprobación, CD), que es independiente de dónde corra la aplicación.

**Costo.** Desplegar la arquitectura de la Eval. 1 costaría del orden de miles de dólares al mes y exigiría los servicios de AWS configurados. Para una landing y una demo, Render Free con GHCR cuesta $0.

**Tiempo.** Montar GameLift, FlexMatch, Cognito y el resto, más pruebas de carga y de latencia, no cabe en el plazo de esta evaluación. Un contenedor estático se despliega en minutos.

**Coherencia con la Eval. 1.** La Eval. 1 descartó contenedores para el *servidor de juego* porque es un único binario con estado y tráfico UDP. Aquí se usa un contenedor para una web estática sin estado; son cargas distintas. La imagen Docker es portable: si la landing se integrara a la plataforma, esa misma imagen podría ejecutarse en un servicio de contenedores de AWS sin cambiar el pipeline de CI.

## Qué se pierde al usar Render Free

- Sin autoescalado ni alta disponibilidad: una sola instancia.
- Se duerme tras 15 minutos sin tráfico (primer acceso lento).
- Sin SLA ni garantía de región cercana a los jugadores. _(Completar: región elegida en Render.)_

Para producción real de la plataforma se aplicaría lo propuesto en la Eval. 1.
