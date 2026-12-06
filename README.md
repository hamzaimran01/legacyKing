# legacyKing

A prototype that reconstructs business rules from legacy code.
The legacy system we study is [webERP](https://github.com/timschofield/webERP), an open-source ERP written in PHP/MySQL.

> Only open-source code and demo data are used in this project. Never add real company data.

## Requirements

- [Git](https://git-scm.com/)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (must be running)

You do **not** need to install PHP or MySQL. Docker provides both.

## Setup

### 1. Clone this repository

```
git clone https://github.com/hamzaimran01/legacyKing.git
cd legacyKing
```

### 2. Download webERP (pinned version)

webERP is not stored in this repo (see `.gitignore`). Clone it into the `weberp` folder and check out the version we use:

```
git clone https://github.com/timschofield/webERP.git weberp
cd weberp
git checkout 4b92a2b2c07228b5115381584f3b7c2e68d093f9
cd ..
```

### 3. Start the containers

```
docker compose up -d
```

This starts two containers:

| Container | Contents | Port on your PC |
|-----------|----------|-----------------|
| `web` | PHP 8.2 + Apache | `8080` |
| `db`  | MariaDB 10.11 | `3307` |

### 4. Run the webERP installer

Open <http://localhost:8080> and follow the installer. Use these database settings:

| Setting  | Value    |
|----------|----------|
| Host     | `db`     |
| User     | `root`   |
| Password | `weberp` |

Choose the **demo company** (`weberpdemo`) so that only demo data is used.

## Daily use

```
docker compose up -d     # start
docker compose down      # stop
```

Edits to files in `weberp/` are visible in the browser immediately, because the folder is shared with the container.

## Notes

- Each person has their own database. Your data is not shared with others.
- Do not commit `weberp/config.php`. The installer creates it and it contains database credentials.
- The password `weberp` is for local development only.

## Tools in this repo

| File | Purpose |
|------|---------|
| `countfiles.py` | Counts the `.php` files in `weberp/` (run with `python countfiles.py`) |
