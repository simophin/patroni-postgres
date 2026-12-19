## PostgreSQL 19

The `ghcr.io/simophin/patroni-postgres` image uses PostgreSQL 19 on
Debian Bookworm and Patroni 4.1.6 with the etcd v3 backend and `etcdctl`.
It includes VectorChord 1.5.0, pgvector 0.8.7, PostGIS, pg_cron, pg_repack, and pgBackRest.
The VectorChord version matches the database image shipped with Immich 4.0.
[Immich 4.0 release notes](https://github.com/immich-app/immich/releases/tag/v4.0.0)

Pull requests build on native amd64 and arm64 runners for validation.
Only pushes to `main` publish a multi-platform image tagged with the Actions
run number, such as `ghcr.io/simophin/patroni-postgres:v13` for run 13.
Pin the desired numbered image and use a PostgreSQL 19 data directory.

Pull request runs can leave gaps in the published numbers. Rerunning a
workflow keeps its original number and performs validation only. A new push
to `main` starts a fresh publishing run.

For existing Immich databases managed by Patroni, include `vchord` in the
cluster's `shared_preload_libraries`. Follow Immich's extension update and
reindex instructions after changing the installed VectorChord version.
[Immich guide for a pre-existing database](https://docs.immich.app/administration/postgres-standalone/)
