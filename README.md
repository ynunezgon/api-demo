# api-demo

Microservicio de ejemplo (Node.js + Express) que consume la plantilla de CI centralizada de [ci-central](https://github.com/ynunezgon/ci-central).

- `src/index.js`: API con los endpoints `/` y `/health`.
- `Dockerfile`: multi-stage build. La etapa `builder` instala todo y corre los tests; la imagen final solo lleva las dependencias de producción y corre como usuario `node`.
- `.github/workflows/ci.yml`: no tiene pasos de construcción. Solo define la regla de concurrencia y llama al workflow reutilizable de ci-central, que construye, escanea con Trivy y publica en GHCR.

Imagen publicada: `ghcr.io/ynunezgon/api-demo:sha-<commit>`.

<!-- prueba de concurrencia 1 -->

<!-- prueba de concurrencia 2 -->
