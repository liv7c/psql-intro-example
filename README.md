# Database example for an introduction to psql

This repo contains a small PostgreSQL database that serves as an example for an [introductory post on `psql`](https://oliviac.dev/blog/quick-introduction-to-psql/).

It is a minimalist example that explores a few database topics (database users, indexes, permissions) and how to leverage `psql` when working with them.

## Requirements

To use this repository, you need to have [Docker](https://docs.docker.com/get-docker/) installed. This project was developed using Docker version 29.9.2.

## Getting started

Start the database with:

```sh
docker compose up -d
```

The compose file at the root launches a PostgreSQL 18 container with a database. The database comes with example users and a few tables populated with seed data.
