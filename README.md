<div align="center">

# 🐳 Docker by me(ABID)

</div>

---

## 📖 Table of Contents

| # | Topic |
|:--|:-----:|
| 1 | [Why Docker?](#1-why-docker-the-problem-it-solves) |
| 2 | [What is Docker?](#2-what-is-docker) |
| 3 | [Docker Container](#3-docker-container) |
| 4 | [Docker Image](#4-docker-image) |
| 5 | [Docker Setup](#5-docker-setup) |
| 6 | [Docker Hub](#6-docker-hub) |
| 7 | [Core Docker Commands](#7-core-docker-commands) |
| 8 | [Image Tags (Versions)](#8-image-tags-versions) |
| 9 | [Image Layers](#9-image-layers) |
| 10 | [Port Binding](#10-port-binding) |
| 11 | [Troubleshooting Commands](#11-troubleshooting-commands) |
| 12 | [Docker vs Virtual Machine](#12-docker-vs-virtual-machine) |
| 13 | [Docker Networking](#13-docker-networking) |
| 14 | [Practical: Node.js + MongoDB + Mongo Express](#14-practical-example-nodejs-app-with-mongodb--mongo-express) |
| 15 | [Quick Reference — Part 1](#15-quick-reference-all-key-commands) |
| 16 | [Full Practical Setup](#16-nodejs--mongodb--mongo-express--full-practical-setup) |
| 17 | [Docker Compose](#17-docker-compose) |
| 18 | [Dockerfile — Containerizing Your App](#18-dockerfile--containerizing-your-own-application) |
| 19 | [Publishing to Docker Hub](#19-publishing-your-image-to-docker-hub) |
| 20 | [Docker Volumes](#20-docker-volumes) |
| 21 | [Docker Networking — In Depth](#21-docker-networking--in-depth) |
| 22 | [Quick Reference — Part 2](#22-quick-reference-all-commands-from-part-2) |
| 23 | [Full Architecture Diagram](#23-full-architecture--everything-together) |

---

## 1. Why Docker? (The Problem It Solves)

### The Classic Scenario

- You build a Node.js app with **Node v16** and **MongoDB v4.2** on your local machine.
- A new team member joins with a different OS (e.g., macOS). They manually install dependencies — maybe Node v20 and MongoDB v6.
- This mismatch causes bugs, version conflicts, and OS-specific CLI errors.

### Common Problems in Large Teams

| Problem | Description |
|---|---|
| Manual installation errors | Each member installs dependencies one by one — error-prone at scale |
| Version mismatch bugs | App code may depend on a specific version of a library |
| OS-specific issues | CLI commands that work on Linux may fail on Windows/macOS |
| Production parity | Same problems occur when deploying to production servers |

> ⚠️ **This gave rise to the classic problem: "It works on my machine!"**
> Docker was built specifically to solve this.

**Real scenario breakdown:**

```
Developer A (Linux)        Developer B (macOS)        Production Server
─────────────────          ─────────────────          ─────────────────
Node v16                   Node v20        ←mismatch→ Node v18
MongoDB v4.2               MongoDB v6      ←mismatch→ MongoDB v5
express v4.17              express v4.18   ←mismatch→ express v4.17

Result: App works on A's machine, breaks on B's, and crashes on server.
```

With Docker, everyone gets the **exact same environment** bundled into one unit.

---

## 2. What is Docker?

Docker is a **platform that helps us build and run containers**.

To understand Docker, you need to understand two key terms:
1. **Docker Container**
2. **Docker Image**

> 💡 **Think of Docker like a shipping container system:**
> Before standard shipping containers, every cargo was loaded differently — prone to damage, loss, delay.
> With standardized containers, cargo is packed once and can travel via ship, truck, or train without repacking.
> Docker does the same for software: **pack once, run anywhere.**

---

## 3. Docker Container

A **container** is a single bundled unit that packages your **application + all its dependencies** together.

### Key Properties of Docker Containers

| Property | Meaning |
|---|---|
| 📦 **Portable** | Can be shared across different machines and operating systems |
| 🪶 **Lightweight** | Very low overhead; small size compared to a Virtual Machine |
| 🔒 **Isolated** | Each container has its own separate environment, file system, and ports |

### Why Isolation is Useful

- You can run **two apps on the same machine** with **different versions** of the same dependency.
- Changes inside a container do NOT affect the host machine.

**Example — Running two isolated apps on one machine:**

```
Host Machine (macOS)
├── Container A
│   ├── App: Project Alpha
│   ├── Node v16
│   └── MongoDB v4.2
│
└── Container B
    ├── App: Project Beta
    ├── Node v20
    └── MongoDB v6

Host machine doesn't need Node or MongoDB installed at all.
```

**Proof of isolation — inside Ubuntu container:**

```bash
# You are inside the Ubuntu container
root@a3f2c1d9e8b7:/# mkdir test-folder
root@a3f2c1d9e8b7:/# ls
# test-folder appears here

# But on your Mac terminal — it doesn't exist
# Host machine is completely unaffected
```

---

## 4. Docker Image

A Docker image is **not a picture** — it is an **executable file containing instructions to build a container**.

### Image vs Container (Class & Object Analogy)

| Concept | OOP | Docker |
|---|---|---|
| Blueprint | Class | Docker Image |
| Instance | Object | Docker Container |
| Memory Usage | Objects use memory | Containers use system resources |

- One image → **multiple containers** can be created from it
- Images have very **small file sizes** (even in KBs)
- When sharing with teammates, you **share the image**, not the container

> 📌 **Docker Image** = Static snapshot/blueprint of the environment
> **Docker Container** = Actual running instance of that environment

**Visual flow:**

```
Docker Hub (remote registry)
       │
       │  docker pull
       ▼
Docker Image (on your machine)
       │
       ├── docker run ──► Container 1 (running)
       ├── docker run ──► Container 2 (running)
       └── docker run ──► Container 3 (stopped)

All 3 containers created from 1 single image.
```

**Resource usage:**

```
Image (hello-world) → Size: ~13 KB   (just instructions, no runtime)
Container (hello-world) → Uses CPU + RAM while running
```

---

## 5. Docker Setup

### Installation

1. Visit **[docker.com](https://docker.com)** → Download **Docker Desktop**
2. Choose your OS: macOS (Intel/Apple Silicon) or Windows (AMD64)
3. Install and restart if prompted
4. Accept the license agreement → Use Recommended Settings → Finish

### Verify Installation

```bash
docker          # Lists all available Docker commands
docker -v       # Check Docker version (e.g., 27.5.19)
```

**Expected output of `docker -v`:**

```
Docker version 27.5.19, build abc1234
```

### Docker Desktop UI

- **Containers tab** → View all running/stopped containers
- **Images tab** → View all downloaded images

**How Docker Desktop works internally:**

```
Your Terminal (CLI)
      │
      │ sends commands
      ▼
Docker Daemon (dockerd) ← the core engine running in background
      │
      ├── Manages Images
      ├── Manages Containers
      ├── Manages Networks
      └── Manages Volumes

Docker Desktop = GUI wrapper around the Docker Daemon
```

---

## 6. Docker Hub

**Docker Hub** ([hub.docker.com](https://hub.docker.com)) is like GitHub, but for Docker images.

| GitHub | Docker Hub |
|---|---|
| Stores: Source Code | Stores: Docker Images |
| `git push` | `docker push` |
| `git pull` / `clone` | `docker pull` |
| Code repository | Image repository |
| Public + Private repos | Public + Private repos |

**How to read a Docker Hub image page:**
- **Overview tab** → what the image does, how to use it
- **Tags tab** → all available versions (e.g., `8.0`, `8.4`, `latest`)
- **Environment Variables section** → required `-e` flags when running
- **Example `docker run` command** → copy-paste ready

---

## 7. Core Docker Commands

### 7.1 Pull an Image

```bash
docker pull <image-name>

docker pull hello-world
docker pull ubuntu
docker pull mysql            # Pulls latest version
docker pull mysql:8.0        # Pulls specific version (tag)
```

<details>
<summary>📋 What happens during docker pull ubuntu</summary>

```
$ docker pull ubuntu

Using default tag: latest                   ← no tag = latest
latest: Pulling from library/ubuntu
3153aa388d02: Pull complete                 ← layer 1 downloaded
Digest: sha256:...
Status: Downloaded newer image for ubuntu:latest
docker.io/library/ubuntu:latest
```

</details>

> `docker pull` → Only downloads the image. No container created.
> `docker run` → Downloads image (if not local) **+ creates + runs** container.

---

### 7.2 List Images

```bash
docker images
```

**Example output:**

```
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
mysql        latest    a3c5a53a3ef4   2 weeks ago    632MB
mysql        8.0       b94f4f46bbd2   3 weeks ago    601MB
ubuntu       latest    c6b84b685f35   4 weeks ago    77.8MB
hello-world  latest    d2c94e258dcb   8 months ago   13.3kB
```

---

### 7.3 Run a Container

```bash
docker run <image-name>              # Create & run new container
docker run -it ubuntu                # Interactive mode (access terminal)
docker run -d mysql                  # Detached mode (run in background)
docker run --name my-db mysql        # Custom container name
docker run -p 8080:3306 mysql        # Port binding
docker run -e MYSQL_ROOT_PASSWORD=secret mysql   # Environment variable
```

**What `-it` actually means:**

```
-i → --interactive  → Keep STDIN open (you can type into it)
-t → --tty          → Allocate a pseudo-terminal (gives you a shell prompt)
```

<details>
<summary>📋 Interactive session example</summary>

```bash
$ docker run -it ubuntu

root@7f3d2a1b9c0e:/#         ← you are now INSIDE the Ubuntu container
root@7f3d2a1b9c0e:/# ls
bin  boot  dev  etc  home  lib ...

root@7f3d2a1b9c0e:/# mkdir my-project
root@7f3d2a1b9c0e:/# exit    ← exits and STOPS the container
```

</details>

---

### 7.4 List Containers

```bash
docker ps           # Running containers only
docker ps -a        # All containers (including stopped)
```

**Status meanings:**
- `Up` → currently running
- `Exited (0)` → stopped cleanly (no error)
- `Exited (1)` → stopped with an error

---

### 7.5 Start / Stop a Container

```bash
docker start <container-name or id>
docker stop <container-name or id>
```

> ⚠️ **Critical difference:**
> - `docker run` = creates a **brand new** container every time
> - `docker run --rm` = when the container exits, Docker removes that container automatically.
> - `docker start` = restarts an **existing** stopped container (your files are intact)

---

### 7.6 Remove Containers and Images

```bash
docker rm <container-name or id>       # Remove a container
docker rmi <image-name or id>          # Remove an image
docker rm container1 container2        # Remove multiple at once
```

> ⚠️ You must **remove the container first** before you can remove its image.

<details>
<summary>📋 Error when removing image with active container</summary>

```bash
$ docker rmi hello-world
Error: conflict: unable to remove — container a1b2c3d4 is using this image

# Correct order:
$ docker rm a1b2c3d4       # Step 1: remove container
$ docker rmi hello-world   # Step 2: now remove image ✓
```

</details>

---

## 8. Image Tags (Versions)

Tags represent **different versions or variants** of the same image. Default tag is `latest`.

```bash
docker pull mysql             # same as mysql:latest
docker pull mysql:8.0         # specifically version 8.0
docker pull node:16           # Node.js version 16
docker pull node:20-alpine    # Node 20, Alpine Linux (smaller size)
```

**Tag syntax:**

```
docker pull image-name:tag
              │          │
              │          └── version/variant (defaults to "latest")
              └── image name on Docker Hub
```

> 💡 **Best practice — version pinning in production:**
> ```bash
> # BAD:  docker pull mysql       → could update to 9.0 and break your app
> # GOOD: docker pull mysql:8.0   → always predictable and stable
> ```

---

## 9. Image Layers

Every Docker image is made up of **multiple stacked layers**.

```
┌─────────────────────────────┐  ← Container Layer (writable, temporary)
├─────────────────────────────┤
│   App-specific layer        │  ← Your app files, configs
├─────────────────────────────┤
│   Dependency layer          │  ← npm packages, pip packages
├─────────────────────────────┤
│   Runtime layer             │  ← Node.js, Python, Java
├─────────────────────────────┤
│   Base OS layer             │  ← Minimal Linux (Alpine, Debian)
└─────────────────────────────┘  ← All read-only (immutable)
```

**Key facts:**
- All layers except the **container layer** are **immutable** (cannot be changed)
- When two image versions share layers, those layers are **downloaded only once**

<details>
<summary>📋 Layer sharing in action</summary>

```bash
# Pull mysql:latest first
$ docker pull mysql
layer1: Pull complete    ← base OS
layer2: Pull complete    ← common libs
layer3: Pull complete    ← mysql core
layer4: Pull complete    ← mysql latest config

# Now pull mysql:8.0
$ docker pull mysql:8.0
layer1: Already exists   ← NOT re-downloaded (shared)
layer2: Already exists   ← NOT re-downloaded (shared)
layer3: Already exists   ← NOT re-downloaded (shared)
layer4: Pull complete    ← only the different layer is new
```

Without layer sharing: 10 versions × 600MB = 6GB
With layer sharing: common layers downloaded once = much less storage

</details>

---

## 10. Port Binding

Every container has its own **isolated ports**, separate from the host machine.

```bash
docker run -p <host-port>:<container-port> <image-name>

docker run -p 8080:3306 mysql     # localhost:8080 → container's port 3306
```

**Port binding diagram:**

```
Your Browser
     │  http://localhost:8080
     ▼
┌──── Host Machine ──────────────────────────────────┐
│   Port 8080 ───────────────────────────────────┐   │
│   Port 3000 ──────────────────────────────┐    │   │
│                                           │    │   │
│   ┌── Container A ──┐       ┌── Container B ──┐│   │
│   │  App on :3000   │       │  MySQL on :3306 ││   │
│   └─────────────────┘       └─────────────────┘│   │
│        ▲                           ▲            │   │
│        └── host:3000               └── host:8080│   │
└────────────────────────────────────────────────────┘
```

> ⚠️ **Rule:** One host port can only be bound to **one container at a time.**

**Common default container ports:**

| Service | Default Port |
|---|---|
| MySQL / MariaDB | 3306 |
| MongoDB | 27017 |
| PostgreSQL | 5432 |
| Redis | 6379 |
| Node.js / Express | 3000 / 5000 |
| Mongo Express UI | 8081 |
| Nginx | 80 |

---

## 11. Troubleshooting Commands

### View Container Logs

```bash
docker logs <container-name>            # Full log history
docker logs <container-name> --tail 20  # Last 20 lines
docker logs <container-name> -f         # Stream live logs
docker logs <container-name> --since 5m # Logs from last 5 minutes
```

**Common log errors and meanings:**

| Error in Log | Cause |
|---|---|
| `Access denied for user 'root'` | Wrong password in `-e` flag |
| `Address already in use` | Host port already taken by another container |
| `no space left on device` | Disk full on host machine |
| `OOMKilled` | Container ran out of memory |

### Execute Commands Inside a Running Container

```bash
docker exec -it <container-name> /bin/bash   # Full bash shell
docker exec -it <container-name> /bin/sh     # Minimal sh (Alpine images)
```

> 📌 `docker exec` enters an **already running** container — without stopping it.
> Exiting with `exit` does **not** stop the container.

<details>
<summary>📋 Practical exec use cases</summary>

```bash
# Check environment variables
$ docker exec -it mysql-latest /bin/bash
root@d8a3f1:/# env | grep MYSQL
MYSQL_ROOT_PASSWORD=secret

# Run MySQL CLI inside container
root@d8a3f1:/# mysql -u root -p

# Check Node version inside a Node container
$ docker exec -it my-node-app node --version
v16.20.2

# Inspect files inside container
$ docker exec -it my-app ls /app
index.js  package.json  node_modules/
```

</details>

**`exec` vs `run -it`:**

```
docker run -it ubuntu /bin/bash      → Creates a NEW container, opens bash
docker exec -it my-ubuntu /bin/bash  → Opens bash in EXISTING running container
```

---

## 12. Docker vs Virtual Machine

| Feature | 🐳 Docker | 💻 Virtual Machine |
|---|---|---|
| What it virtualizes | Application layer only | OS kernel + application layer |
| Size | Small (MBs / KBs) | Large (GBs) |
| Startup speed | Seconds | Minutes |
| Overhead | Low | High |
| OS compatibility | Initially Linux-focused | Compatible with all host OS |

**Architecture comparison:**

```
DOCKER                              VIRTUAL MACHINE
──────────────────────              ──────────────────────
┌──────────────────────┐            ┌──────────────────────┐
│  Container A  │  B   │            │  VM 1      │  VM 2   │
│  App    │  App│      │            │ ┌────────┐ │┌───────┐│
├──────────────────────┤            │ │App+OS  │ ││App+OS ││
│   Docker Engine      │            │ │Kernel  │ ││Kernel ││
├──────────────────────┤            │ └────────┘ │└───────┘│
│   Host OS Kernel     │ ← shared   ├──────────────────────┤
├──────────────────────┤            │   Hypervisor         │
│   Hardware           │            ├──────────────────────┤
└──────────────────────┘            │   Host OS + Hardware │
                                    └──────────────────────┘
```

**Real size comparison:**

```
Ubuntu Docker Image    → ~77 MB
Ubuntu VM (VirtualBox) → ~2-4 GB

MySQL Docker Image     → ~600 MB
MySQL on a VM          → ~4.5 GB+
```

---

## 13. Docker Networking

When containers need to talk to each other **directly** (without going through host ports), use a **Docker Network**.

```bash
docker network ls                      # List all networks
docker network create <network-name>   # Create a custom network
docker run --network <network-name> …  # Attach container to network
```

**Default networks Docker creates:**

```bash
$ docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
a1b2c3d4e5f6   bridge    bridge    local   ← default for all containers
b2c3d4e5f6a7   host      host      local   ← container shares host network
c3d4e5f6a7b8   none      null      local   ← no network, fully isolated
```

**Why use a custom network?**

```
Default bridge network:
  Container A → reaches B via IP (e.g., 172.17.0.2)
  IP changes on restart → unreliable ❌

Custom named network:
  Container A → reaches B by NAME (e.g., "mongo")
  Name is always fixed → reliable ✓
```

---

## 14. Practical Example: Node.js App with MongoDB + Mongo Express

### Step 1 — Create a Docker Network

```bash
docker network create mongo-network
```

### Step 2 — Run MongoDB Container

```bash
docker run -d \
  -p 27017:27017 \
  --name mongo \
  --network mongo-network \
  -e MONGO_INITDB_ROOT_USERNAME=admin \
  -e MONGO_INITDB_ROOT_PASSWORD=qwerty \
  mongo
```

### Step 3 — Run Mongo Express Container

```bash
docker run -d \
  -p 8081:8081 \
  --name mongo-express \
  --network mongo-network \
  -e ME_CONFIG_MONGODB_ADMINUSERNAME=admin \
  -e ME_CONFIG_MONGODB_ADMINPASSWORD=qwerty \
  -e ME_CONFIG_MONGODB_URL=mongodb://admin:qwerty@mongo:27017/ \
  mongo-express
```

### Step 4 — Verify

```bash
docker ps
# CONTAINER ID   IMAGE           STATUS   PORTS                      NAMES
# d8a3f1b2c4e5   mongo           Up       0.0.0.0:27017->27017/tcp   mongo
# a1b2c3d4e5f6   mongo-express   Up       0.0.0.0:8081->8081/tcp     mongo-express
```

### Step 5 — Access UIs

| Service | URL |
|---|---|
| Mongo Express (DB UI) | http://localhost:8081 |
| Node.js App | http://localhost:5050 |

---

## 15. Quick Reference: All Key Commands

```bash
# ── Images ──────────────────────────────────────────────
docker pull <image>              # Download image
docker images                    # List images
docker rmi <image>               # Delete image

# ── Containers ──────────────────────────────────────────
docker run <image>               # Create & run new container
docker run -d <image>            # Run in background
docker run -it <image>           # Run in interactive mode
docker run -p host:container     # Port binding
docker run --name name <image>   # Custom container name
docker run --network net <image> # Attach to a network
docker run -e KEY=VALUE <image>  # Set environment variable

docker ps                        # Running containers
docker ps -a                     # All containers
docker start <name/id>           # Start existing container
docker stop <name/id>            # Stop container
docker rm <name/id>              # Delete container

# ── Debugging ────────────────────────────────────────────
docker logs <name/id>            # View container logs
docker logs <name/id> -f         # Stream live logs
docker logs <name/id> --tail 20  # Last 20 lines
docker exec -it <name> /bin/bash # Access container terminal

# ── Networking ───────────────────────────────────────────
docker network ls                # List networks
docker network create <name>     # Create new network
```

---

## 16. Node.js + MongoDB + Mongo Express — Full Practical Setup

### Application Overview

```
test-app/
├── server.js          ← Express backend (port 5050)
├── Dockerfile         ← Instructions to containerize this app
├── mongodb.yaml       ← Docker Compose file
└── public/
    ├── index.html     ← Registration form UI
    └── script.js      ← Frontend logic
```

**Routes:**
- `GET /get-users` → fetch all users from MongoDB
- `POST /add-user` → insert a new user into MongoDB

<details>
<summary>📋 server.js (simplified)</summary>

```js
const express = require('express');
const MongoClient = require('mongodb').MongoClient;
const app = express();

app.use(express.json());
app.use(express.static('public'));

const mongoUrl = 'mongodb://admin:qwerty@localhost:27017';

app.get('/get-users', async (req, res) => {
  const client = await MongoClient.connect(mongoUrl);
  const db = client.db('apna-college-db');
  const users = await db.collection('users').find().toArray();
  res.json(users);
});

app.post('/add-user', async (req, res) => {
  const client = await MongoClient.connect(mongoUrl);
  const db = client.db('apna-college-db');
  await db.collection('users').insertOne(req.body);
  res.json({ message: 'User added!' });
});

app.listen(5050, () => console.log('Server running on port 5050'));
```

</details>

**Full system architecture:**

```
Browser
  │
  ├── localhost:5050 ──► Node.js App (host machine)
  │                          │
  │                          │ connects to MongoDB via port 27017
  │                          ▼
  │                   ┌─── mongo-network ──────────────────────┐
  │                   │                                         │
  │                   │   ┌────────────────┐                   │
  └── localhost:8081 ─┼──►│  mongo-express │  (Admin UI)       │
                      │   └───────┬────────┘                   │
                      │           │ talks to mongo by name      │
                      │           ▼                             │
                      │   ┌────────────────┐                   │
                      │   │     mongo      │  (MongoDB DB)      │
                      │   └────────────────┘                   │
                      └─────────────────────────────────────────┘
```

---

## 17. Docker Compose

### What is Docker Compose?

Docker Compose lets you define all your containers in a **single YAML file** and start them all with one command.

> 💡 **Docker Compose = A tool for defining and running multi-container applications.**

| Without Compose | With Compose |
|---|---|
| Long `docker run` commands | One clean YAML file |
| Hard to edit flags inline | Easy to edit and version-control |
| Run each container separately | `docker compose up` → all start together |
| Manual network creation | Network created automatically |

### YAML File Structure

```yaml
version: '3.8'    # Optional in newer versions

services:
  mongo:
    image: mongo
    ports:
      - "27017:27017"
    environment:
      MONGO_INITDB_ROOT_USERNAME: admin
      MONGO_INITDB_ROOT_PASSWORD: qwerty

  mongo-express:
    image: mongo-express
    ports:
      - "8081:8081"
    environment:
      ME_CONFIG_MONGODB_ADMINUSERNAME: admin
      ME_CONFIG_MONGODB_ADMINPASSWORD: qwerty
      ME_CONFIG_MONGODB_URL: mongodb://admin:qwerty@mongo:27017/
```

> 📌 **No network block needed** — Docker Compose automatically creates a shared default network for all services in the file.

### Building images with Docker Compose

- In the YAML, a service either uses **`image: nginx`** (pull a ready-made image) or **`build: .`** / **`build: ./my-service`** (build from a **Dockerfile** in that context).
- **`docker compose build`** — builds every service that has **`build:`**. Does **not** start containers. Use the same **`-f`** as for **`up`** if the file is not the default name:

```bash
docker compose build
docker compose -f mongodb.yaml build
```

- **`docker compose up --build`** — **rebuilds** those images **then** starts the stack. Use this after you change the Dockerfile or copied app files so containers don’t keep running an old image.

```bash
docker compose up --build
docker compose -f mongodb.yaml up -d --build
```

- **`up`** without **`--build`** still **builds once** if the image is **missing**; it does **not** force a fresh build when the image already exists locally.
- Optional: **`docker compose build --no-cache`** — ignore layer cache (slower, useful when debugging a broken build).

### Docker Compose Commands

```bash
# Build images only (services with build: in the YAML)
docker compose -f mongodb.yaml build

# Start all containers (detached); rebuild first if you changed the Dockerfile / code
docker compose -f mongodb.yaml up -d --build

# Start detached without forcing rebuild (reuses existing images)
docker compose -f mongodb.yaml up -d

# Stop and remove all containers + network
docker compose -f mongodb.yaml down

# Delete a specific network manually
docker network rm mongo-network
```

**What `docker compose down` removes:**

```
✓ All containers defined in the YAML
✓ The auto-created default network
✗ Does NOT remove images
✗ Does NOT remove volumes (add --volumes flag to also remove volumes)
```

<details>
<summary>📋 Full compose run example with output</summary>

```bash
docker compose -f mongodb.yaml up -d

# [+] Running 3/3
#  ✔ Network test-app_default          Created
#  ✔ Container test-app-mongo-1        Started
#  ✔ Container test-app-mongo-express  Started

docker compose -f mongodb.yaml down

# [+] Running 3/3
#  ✔ Container test-app-mongo-express  Removed
#  ✔ Container test-app-mongo-1        Removed
#  ✔ Network test-app_default          Removed
```

</details>

---

## 18. Dockerfile — Containerizing Your Own Application

### What is a Dockerfile?

A **Dockerfile** is a text file with step-by-step instructions to build a Docker image from your own application.

```
Your App + Dockerfile  →  docker build  →  Image  →  docker run  →  Container
```

**In a real CI/CD pipeline:**

```
Developer pushes code to GitHub
         │
         ▼
Jenkins reads the Dockerfile
         │
         ▼
Jenkins builds a Docker Image
         │
         ▼
Image pushed to Docker Hub (public or private)
         │
         ▼
Team pulls image → runs containers → deploys to server
```

### Dockerfile Instructions Reference

| Instruction | Purpose | Example |
|---|---|---|
| `FROM` | Set the base image | `FROM node:20` |
| `WORKDIR` | Set working directory inside container | `WORKDIR /app` |
| `COPY` | Copy files from host to image | `COPY . /app` |
| `RUN` | Execute command during image build | `RUN npm install` |
| `CMD` | Default command when container starts | `CMD ["node", "server.js"]` |
| `EXPOSE` | Document port the app listens on | `EXPOSE 5050` |
| `ENV` | Set environment variables | `ENV NODE_ENV=production` |

> ⚠️ **RUN vs CMD:**
> - `RUN` → executes during **image build** — can have many
> - `CMD` → executes when **container starts** — only **ONE** allowed

### Image Layering (Base Image Chain)

```
debian:bookworm-slim   ← base OS layer
       ↑
   node:20            ← Node.js installed on top of Debian
       ↑
   test-app:1.0       ← Your app installed on top of Node
```

This is what "image layers" means — every `FROM` adds a layer on top.

### Complete Dockerfile for Node.js App

```dockerfile
FROM node

ENV MONGO_DB_USERNAME=admin \
    MONGO_DB_PASSWORD=qwerty

RUN mkdir -p /test-app

COPY . /test-app

CMD ["node", "/test-app/server.js"]
```

**If node_modules is excluded (recommended):**

```dockerfile
FROM node

ENV MONGO_DB_USERNAME=admin \
    MONGO_DB_PASSWORD=qwerty

WORKDIR /test-app

COPY . .

RUN npm install

CMD ["node", "server.js"]
```

**`.dockerignore` file (to exclude unnecessary files):**

```
node_modules
Dockerfile
*.yaml
.git
```

### Build and Run

```bash
# Build image
docker build -t test-app:1.0 .

# Verify it was created
docker images
# REPOSITORY   TAG    IMAGE ID       SIZE
# test-app     1.0    a3f2c1d9e8b7   910MB

# Run container
docker run test-app:1.0

# Run in interactive mode to explore
docker run -it test-app:1.0 /bin/bash
```

<details>
<summary>📋 Full docker build output</summary>

```
Step 1/5 : FROM node
 ---> Pulling node base image

Step 2/5 : ENV MONGO_DB_USERNAME=admin
 ---> Setting env variable

Step 3/5 : RUN mkdir -p /test-app
 ---> Creating directory

Step 4/5 : COPY . /test-app
 ---> Copying files

Step 5/5 : CMD ["node", "/test-app/server.js"]
 ---> Setting startup command

Successfully built a3f2c1d9e8b7
Successfully tagged test-app:1.0
```

</details>

---

## 19. Publishing Your Image to Docker Hub

### Step-by-Step

**Step 1 — Create a repository on Docker Hub**

```
hub.docker.com → Repositories → Create Repository
→ Name: test-application
→ Visibility: Public / Private
→ Create
```

**Step 2 — Build image with Docker Hub format**

```bash
# Format: docker build -t <username>/<repo-name>:<tag> .
docker build -t devapnacollege/test-application:1.0 .
```

**Step 3 — Log in**

```bash
docker login         # Enter username + password
# OR browser-based (more secure):
# Docker prints a URL + one-time code → confirm in browser
```

**Step 4 — Push**

```bash
docker push devapnacollege/test-application:1.0
```

**Step 5 — Anyone can now pull and run your image**

```bash
docker pull devapnacollege/test-application:1.0
docker run -p 5050:5050 devapnacollege/test-application:1.0
```

---

## 20. Docker Volumes

### The Problem

By default, **all container data is temporary**. When a container stops and restarts, everything resets.

```
MongoDB container running
  ├── Create database: apna-college-db
  ├── Add collection: users
  └── Insert documents: { name: "John" ... }

docker compose down   ← container removed

docker compose up -d  ← fresh container

MongoDB running again
  └── apna-college-db? ❌ GONE
```

### What is a Volume?

A **Docker Volume** is persistent storage that lives **outside the container** on the host machine, mounted into the container.

```
Host Machine
├── /var/lib/docker/volumes/my-volume/   ← Volume (managed by Docker)
│         ↑ mounted
└── Container
    └── /data/db   ← MongoDB writes here → data also appears in volume
```

**Even if you delete the container — data in the volume survives. ✓**

### Types of Volumes

| Type | Syntax | Managed by | Use case |
|---|---|---|---|
| **Named Volume** | `-v my-vol:/data/db` | Docker | ✅ Production — most preferred |
| **Anonymous Volume** | `-v /data/db` | Docker | Temporary, throwaway data |
| **Bind Mount** | `-v /host/path:/data/db` | Host OS | Development — direct host access |

### Practical Example — Bind Mount

```bash
docker run -it \
  -v /Users/abc/Desktop/data:/test/data \
  ubuntu

# Inside container: create files
root@container:/test/data# touch index.html server.js

# On HOST Desktop/data folder → index.html and server.js appear here too!

# Stop → restart → files still there ✓
# Delete container → files on host still survive ✓
```

### Volumes in Docker Compose YAML

```yaml
services:
  mongo:
    image: mongo
    ports:
      - "27017:27017"
    environment:
      MONGO_INITDB_ROOT_USERNAME: admin
      MONGO_INITDB_ROOT_PASSWORD: qwerty
    volumes:
      - /Users/abc/Desktop/data:/data/db
      #  host path              container path (MongoDB's default data dir)
```

**Testing persistence:**

```bash
# 1. Start containers
docker compose -f mongodb.yaml up -d

# 2. Add data in Mongo Express (localhost:8081)

# 3. Stop and remove containers
docker compose -f mongodb.yaml down

# 4. Start fresh containers
docker compose -f mongodb.yaml up -d

# 5. Go to localhost:8081
#    → Database still there ✓  Collection still there ✓  Documents still there ✓
```

### Volume Commands

```bash
docker volume ls                  # List all volumes
docker volume create my-volume    # Create a named volume
docker volume inspect my-volume   # See where it lives on host
docker volume rm my-volume        # Delete a specific volume
docker volume prune               # Delete all unused anonymous volumes
```

**Where Docker stores volumes:**

```
Windows:    C:\ProgramData\docker\volumes\
Linux:      /var/lib/docker/volumes/
Mac:        Inside Docker VM (not directly accessible from macOS)
            → Use Bind Mounts for direct Mac access
```

### Named vs Anonymous vs Bind Mount

```bash
# Named Volume (production best practice)
docker run -v mongo-data:/data/db mongo

# Anonymous Volume (temporary)
docker run -v /data/db mongo

# Bind Mount (development)
docker run -v /Users/abc/Desktop/data:/data/db mongo
```

---

## 21. Docker Networking — In Depth

### What is Docker Networking?

Docker networking defines **how containers communicate** — with each other, the host, and the internet.

```bash
docker network ls                      # List all networks
docker network create my-network       # Create custom network
docker network rm my-network           # Delete network
docker network inspect bridge          # Inspect containers in network
```

### The Three Default Network Drivers

#### 🔵 Bridge (Default)

```
- DEFAULT for all new containers
- Containers on same bridge CAN communicate
- Containers CAN reach the internet (outbound)
- Host accesses containers via port binding (-p)
```

**Two sub-types:**

| Type | Created by | Inter-container communication |
|---|---|---|
| Default Bridge | Docker automatically | By IP address only (fragile) |
| **Custom Bridge** | `docker network create` | By **container name** ✅ (reliable) |

```bash
# Create custom bridge
docker network create mongo-network

# Both containers join it → can talk by name
docker run -d --network mongo-network --name mongo mongo
docker run -d --network mongo-network --name mongo-express mongo-express

# mongo-express reaches mongo just by name "mongo"
# mongodb://admin:qwerty@mongo:27017/
```

#### 🟡 Host

```
- Container shares SAME network as host machine
- Container has NO separate IP address
- No port binding needed
- Best performance (no network translation)
- Works best on Linux
```

#### 🔴 None (Null)

```
- Container is COMPLETELY isolated
- No connection to other containers
- No connection to host
- No internet access
- Use case: maximum security, air-gapped batch jobs
```

### All Drivers Compared

| Driver | Container ↔ Container | Container ↔ Host | Internet | Use case |
|---|---|---|---|---|
| bridge (default) | ✓ via IP | ✓ via port binding | ✓ | General purpose |
| **bridge (custom)** | ✓ via name | ✓ via port binding | ✓ | Multi-container apps ✅ |
| host | ✓ same network | ✓ same network | ✓ | High performance, Linux |
| none | ✗ | ✗ | ✗ | Maximum isolation |

### Docker Compose + Networking

```yaml
services:
  mongo:
    image: mongo
  mongo-express:
    image: mongo-express
    environment:
      ME_CONFIG_MONGODB_URL: mongodb://admin:qwerty@mongo:27017/
      #                                              ^^^^
      #                             Container name works because
      #                             Compose puts both in same network automatically
```

```bash
docker compose up -d
# ✔ Network test-app_default  Created  ← auto-created
# ✔ Container mongo            Started
# ✔ Container mongo-express    Started

docker compose down
# ✔ Containers Removed
# ✔ Network test-app_default  Removed  ← auto-cleaned
```

---

## 22. Quick Reference: All Commands from Part 2

```bash
# ── Docker Compose ───────────────────────────────────────
docker compose -f <file>.yaml up -d    # Start all containers
docker compose -f <file>.yaml down     # Stop and remove all containers

# ── Build Your Own Image ─────────────────────────────────
docker build -t <name>:<tag> .         # Build image from Dockerfile
docker build -t user/repo:1.0 .        # Build with Docker Hub naming

# ── Push to Docker Hub ───────────────────────────────────
docker login                           # Log in to Docker Hub
docker logout                          # Log out
docker push <username>/<repo>:<tag>    # Push image

# ── Docker Volumes ───────────────────────────────────────
docker volume ls                       # List all volumes
docker volume create <name>            # Create a named volume
docker volume inspect <name>           # Inspect volume details
docker volume rm <name>                # Delete a specific volume
docker volume prune                    # Delete unused anonymous volumes

# Mount types:
docker run -v <vol-name>:/path image   # Named volume
docker run -v /host/path:/path image   # Bind mount
docker run -v /path image              # Anonymous volume

# ── Docker Networking ────────────────────────────────────
docker network ls                      # List all networks
docker network create <name>           # Create a custom network
docker network rm <name>               # Delete a network
docker network inspect <name>          # See containers in network
docker run --network <name> image      # Attach container to network

# ── Dockerfile Instructions ──────────────────────────────
# FROM <image>         → Base image
# WORKDIR /path        → Set working directory
# COPY . /path         → Copy files from host to image
# RUN <command>        → Run during build (can have many)
# CMD ["cmd", "arg"]   → Run when container starts (only one)
# EXPOSE <port>        → Document the port
# ENV KEY=VALUE        → Set environment variable
```

---

## 23. Full Architecture — Everything Together

```
┌─────────────────────────────────────────────────────────────────┐
│                         Host Machine                            │
│                                                                 │
│   Node.js App  (localhost:5050)                                │
│        │                                                        │
│        │  connects to mongodb://admin:qwerty@mongo:27017        │
│        │                                                        │
│   ┌────┴───────── Docker Environment ────────────────────────┐  │
│   │                                                           │  │
│   │   ┌──────────────── mongo-network ───────────────────┐   │  │
│   │   │                                                   │   │  │
│   │   │   ┌─────────────┐      ┌──────────────────────┐  │   │  │
│   │   │   │    mongo    │      │    mongo-express      │  │   │  │
│   │   │   │ port: 27017 │      │    port: 8081         │  │   │  │
│   │   │   └──────┬──────┘      └──────────────────────┘  │   │  │
│   │   │          │ Volume                                  │   │  │
│   │   └──────────┼─────────────────────────────────────┘  │   │  │
│   │              │                                          │   │  │
│   │   ┌──────────▼────────────────────┐                   │   │  │
│   │   │   Volume: /Desktop/data       │  ← Data persists  │   │  │
│   │   │   (or named Docker volume)    │    even after      │   │  │
│   │   └───────────────────────────────┘    container deleted│  │  │
│   └───────────────────────────────────────────────────────┘  │  │
└─────────────────────────────────────────────────────────────────┘

Browser → localhost:8081 → Mongo Express UI (view/edit DB)
Browser → localhost:5050 → Node.js App (GET /get-users, POST /add-user)
```

---

<div align="center">



[ MASTER BLASTER ABID ]




</div>

---

## General project folder structure (this repo)

Use a layout like this for a small Node app you containerize from the repo root:

```text
your-project/
├── Dockerfile              # build instructions (often beside compose)
├── docker-compose.yml      # optional; defines services, ports, build context
├── .dockerignore           # optional; shrinks build context / speeds builds
├── app/                    # application source (example)
│   ├── package.json
│   └── server.js
└── README.md
```

**Next steps after the files exist**

1. **Docker Compose (from repo root)**  
   - Start Docker Desktop.  
   - Run: `docker compose up --build`  `or` `docker compose build , docker compose up`
   -if there are many .yaml and you want to run particular .yaml then use this command to build `docker compose -f <my-stack.yaml> build` `or` `docker compose -f my-stack.yaml up --build`
   - Open the app in the browser (e.g. **http://localhost:3000** if you map `3000:3000`).  
   - Stop: `Ctrl+C`, then `docker compose down`.

2. **Direct build and run (no Compose)**  
   - Start Docker Desktop.  
   - Build: `docker build -t your-image-name .`  
   - Run: `docker run --rm -p 3000:3000 your-image-name`  
   - Open the same URL; if port 3000 is busy on the host, use e.g. `-p 3001:3000` and open **http://localhost:3001**.  
   - Stop: `Ctrl+C` in the terminal where the container runs (or `docker stop` with the container name/id).

---

## Naming the image and the container (examples)

### Plain Docker

```bash
# Build and name the image
docker build -t myshop-api:1.0 .

# Run and name the container (uses that image)
docker run --name myshop-api-container --rm -p 3000:3000 myshop-api:1.0
```

- **Image:** `myshop-api:1.0`
- **Container:** `myshop-api-container`

### Docker Compose (`docker-compose.yml`)

```yaml
services:
  api:
    build: .
    image: myshop-api:1.0        # name/tag of the built image
    container_name: myshop-api   # name of the running container
    ports:
      - "3000:3000"
```

```bash
docker compose up -d --build
```

### Compose without `container_name` (auto-generated container name)

```yaml
services:
  api:
    build: .
    image: myshop-api:1.0
    ports:
      - "3000:3000"
```

Compose still tags the image as `myshop-api:1.0`, but the **container** name looks like `foldername-api-1` (from the project directory + service name).

### Pull-only image + named container

```yaml
services:
  web:
    image: nginx:alpine
    container_name: my-nginx
    ports:
      - "8080:80"
```

No `build:` — the **image** is `nginx:alpine`; the **container** is `my-nginx`.

### Quick reference

| Goal | How |
|------|-----|
| Name the **image** | `docker build -t name:tag` or `image:` under the service in Compose |
| Name the **container** | `docker run --name ...` or `container_name:` in Compose |

**Note:** `container_name` fixes a single instance name; for multiple replicas of the same service you usually omit it.

