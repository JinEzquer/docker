# Symfony in Docker

## Build (required image name)

```bash
docker build -t platform-your-section .
```

## Run (required container name) + browse at http://localhost:9000

```bash
docker run --rm --name platform-your-section-container -p 9000:8000 platform-your-section
```

