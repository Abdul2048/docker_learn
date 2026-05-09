# Web flow in this project

This document traces how **HTTP traffic** reaches the Node app.

## 1. How the `web` container starts

1. **Docker Compose** builds an image from the `Dockerfile` in the project root (`build: .`).
2. The **Dockerfile** runs a multi-stage build:
   - **Stage `deps`**: copies `app/package.json`, runs `npm install --omit=dev`, produces `node_modules`.
   - **Stage `runner`**: copies `node_modules` from `deps`, copies all of `app/` into `/app`, switches to a non-root user, and sets **`CMD ["node", "server.js"]`**.
3. Compose starts the **`web`** service from that image. No extra services or env vars are required.

## 2. Browser → app (port mapping)

```text
Your machine (host)          Docker
──────────────────          ─────────────────────────────
Browser :3000    ───────►   web container :3000
  (localhost)               (Express listens on 0.0.0.0:3000)
```

- Compose maps **`"3000:3000"`**: host TCP **3000** forwards to container TCP **3000**.
- Inside `app/server.js`, **`app.listen(PORT, "0.0.0.0", …)`** binds to all interfaces in the container so the port publish works (binding only to `127.0.0.1` inside the container would block external connections).

## 3. Request flow inside Express

| Path | What happens |
|------|----------------|
| **`GET /`** | Returns a small HTML page. It uses **`os.hostname()`**, which inside the container is the container’s hostname (useful to see you are not on the host OS). |
| **`GET /health`** | Returns JSON **`{ "status": "ok" }`**. Typical use: probes and “is the process up?” checks. |

## 4. End-to-end picture (Compose)

```mermaid
flowchart LR
  B[Browser]
  H[Host :3000]
  W[web container\nExpress :3000]

  B --> H
  H --> W
```

## 5. Running without Compose (optional)

You can build and run the same image manually, for example:

```text
docker build -t docker-learn-web .
docker run --rm -p 3000:3000 docker-learn-web
```

Then open http://localhost:3000 — same behavior as `docker compose up`.
