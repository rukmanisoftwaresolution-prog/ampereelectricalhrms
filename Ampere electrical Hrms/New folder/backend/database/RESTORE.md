# Restore HRMS database

Source: PostgreSQL 16.4, database `hrms_db` (47 tables). Target should be PostgreSQL 16+.

## 1. Create role and database (as the postgres superuser)

```
psql -U postgres -c "CREATE ROLE hrms_user LOGIN PASSWORD 'hrms_pass';"
psql -U postgres -c "CREATE DATABASE hrms_db OWNER hrms_user;"
```

## 2. Restore (either file)

Plain SQL:
```
psql -U hrms_user -h localhost -d hrms_db -f hrms_db_backup.sql
```

Custom format:
```
pg_restore -U hrms_user -h localhost -d hrms_db --no-owner --clean --if-exists hrms_db_backup.dump
```

Both files drop and recreate the objects they contain, so only restore into the intended database.

## 3. Uploaded files (claim bills)

`hrms-uploads.zip` holds the app's upload folder (`app.uploads.dir=${user.home}/hrms-uploads`).
Extract it into the user's home directory on the new machine so it becomes `<home>\hrms-uploads`:
```
Expand-Archive hrms-uploads.zip -DestinationPath $env:USERPROFILE
```

## Docker (docker-compose.yml)

```
docker compose up -d db
docker cp hrms_db_backup.sql hrms-db:/tmp/
docker exec hrms-db psql -U hrms_user -d hrms_db -f /tmp/hrms_db_backup.sql
```
