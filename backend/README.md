# Properti backend

## Users table only (current scope)

Schema and sqlc queries are intentionally limited to **`users`** until you confirm data in Turso. Add more migrations and `db/queries/*.sql` files incrementally.

## Migrations (goose + Turso)

Uses goose driver **`turso`** with URL `$(TURSO_URL)?authToken=$(TURSO_TOKEN)` (`goose turso`, not `libsql`).

Set `TURSO_URL` and `TURSO_TOKEN` in **`backend/.env`** (copy from [.env.example](.env.example)), then **`cd backend`** before `make`:

```bash
make db.migrate
# or: make db.prepare   # same as db.migrate for this Turso setup
make db.migrate.status
```

Migration files use a **timestamp + descriptive name** (Rails-style), e.g. `20260519120000_add_users_table.sql`.

### Verify in Turso

After `make db.migrate`, open the Turso shell or dashboard and run:

```sql
SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name;
SELECT * FROM users;
```

### If you previously applied the old `001_initial.sql`

That file was removed. If goose already recorded version `1` on your database, fix the remote DB’s `goose_db_version` (or reset the dev database) before re-running migrations, or goose will skip the new files.

## sqlc

```bash
make generate
```

Only [db/queries/users.sql](db/queries/users.sql) is wired for now.
