# Postgres + Vector Search Stack (Ubuntu) — Dev Setup Outline

Goal: PostgreSQL 17 with four extensions: pgvector (vector), VectorChord (vchord), pg_search (BM25), and pg_trgm (fuzzy matching).

## 0. Prereqs

Ubuntu Server, sudo access

Keep everything over TCP (-h 127.0.0.1) to use password auth

```bash
sudo apt update
sudo apt install -y build-essential linux-headers-$(uname -r) curl ca-certificates gnupg
```

## 1. Install PostgreSQL 17 (PGDG repo)
```bash
sudo apt install -y postgresql-common
sudo /usr/share/postgresql-common/pgdg/apt.postgresql.org.sh
sudo apt update
sudo apt install -y postgresql-17
sudo systemctl status postgresql
```

## 2. Install VectorChord (vchord) and preload it

Use the .deb that matches your arch and PG major (example shows PG 17).

```bash
ARCH=$(dpkg --print-architecture)   # amd64 or arm64
wget https://github.com/tensorchord/VectorChord/releases/download/0.5.3/postgresql-17-vchord_0.5.3-1_${ARCH}.deb
```

if _apt sandbox warning appears, move the deb to /tmp first:

```bash
sudo mv postgresql-17-vchord_0.5.3-1_${ARCH}.deb /tmp/
sudo apt install -y /tmp/postgresql-17-vchord_0.5.3-1_${ARCH}.deb
```

# Preload vchord and restart
```bash
sudo -u postgres psql -c "ALTER SYSTEM SET shared_preload_libraries = 'vchord';"
sudo systemctl restart postgresql
```

## 3. Install pgvector (vector)
```bash
sudo apt update
sudo apt install -y postgresql-17-pgvector
```

## 4. Install ParadeDB pg_search (BM25)

libicu version depends on Ubuntu release: 22.04→libicu70, 24.04→libicu74.

```bash
sudo apt-get install -y libicu70 || sudo apt-get install -y libicu74
```
```bash
UBU_CODENAME=$(. /etc/os-release; echo $VERSION_CODENAME)  # jammy or noble
ARCH=$(dpkg --print-architecture)
```
```bash
curl -L \
  "https://github.com/paradedb/paradedb/releases/download/v0.18.11/postgresql-17-pg-search_0.18.11-1PARADEDB-${UBU_CODENAME}_${ARCH}.deb" \
  -o /tmp/pg_search.deb
sudo apt-get install -y /tmp/pg_search.deb
```

## 5. Create app role & database; enable SCRAM over TCP

Create role/db

```bash
sudo -u postgres psql <<'SQL'
CREATE ROLE rag WITH LOGIN PASSWORD 'change_me_STRONG' CREATEDB;
CREATE DATABASE ragdb OWNER rag;
ALTER SYSTEM SET password_encryption = 'scram-sha-256';
SQL
```

```
# Ensure pg_hba.conf allows SCRAM on localhost (these lines should exist):
# local   all             postgres                                peer
# local   all             all                                     peer
# host    all             all             127.0.0.1/32            scram-sha-256
# host    all             all             ::1/128                 scram-sha-256
```

```bash
sudo systemctl restart postgresql
```

## 6. Create extensions in the target DB (once, as superuser)

Extensions are per-database. Do this in ragdb.

```bash
sudo -u postgres psql -d ragdb <<'SQL'
CREATE EXTENSION IF NOT EXISTS vector;
CREATE EXTENSION IF NOT EXISTS vchord;
CREATE EXTENSION IF NOT EXISTS pg_search;
CREATE EXTENSION IF NOT EXISTS pg_trgm;  -- optional but handy
SQL
```

## 7. Tune VectorChord & verify

Better recall at slight cost: set probes

```bash
sudo -u postgres psql -c "ALTER SYSTEM SET vchordrq.probes = 100;"
sudo systemctl restart postgresql
```

# Verify extensions as app user (TCP to use password)
```bash
psql -h 127.0.0.1 -U rag -d ragdb -c "\dx"
```


Expected to see (versions may vary):

vector (pgvector)

vchord

pg_search

pg_trgm

## 8. Common gotchas we hit (and fixes)

_apt sandbox notice when installing a local .deb: move the file to /tmp before apt install.

required extension "vector" is not installed when creating vchord: install postgresql-17-pgvector, then CREATE EXTENSION vector first.

Peer vs password auth: always use -h 127.0.0.1 to trigger SCRAM/password (your pg_hba uses peer for local sockets).

Create extensions in the right DB: we first created in postgres; then re-created in ragdb.

## 9. (Optional) Helpful indexes you’ll create later

Vector ANN (HNSW) on your embedding column (e.g., vector(768) with vector_cosine_ops).

BM25 index via pg_search on (id, title, chunk_text) with WITH (key_field='id').

GIN on JSONB metadata (for filters), and generated columns for hot keys.

## 10. One-line verification snippets

TCP login test
```bash
psql -h 127.0.0.1 -U rag -d ragdb -c "SELECT current_user;"
```

Extensions present
```bash
psql -h 127.0.0.1 -U rag -d ragdb -c "SELECT extname, extversion FROM pg_extension ORDER BY extname;"
```


You now have: Postgres 17 + pgvector, VectorChord, pg_search (BM25), and pg_trgm ready for your RAG tables and indexes.
