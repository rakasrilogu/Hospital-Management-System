# Hospital Management System

This repository contains the Spring Boot hospital management application and its project documents.

## Local configuration

Copy `src/main/resources/application.properties.example` to `src/main/resources/application.properties`, then provide the database and administrator credentials using environment variables:

- `DB_USERNAME`
- `DB_PASSWORD`
- `ADMIN_USERNAME`
- `ADMIN_PASSWORD`

The local `application.properties` file is ignored by Git. The admin login is disabled until both admin environment variables are set.

`db/schema.sql` contains the database schema only; the original dump's sample records are not included.
