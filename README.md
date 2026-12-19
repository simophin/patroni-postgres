## PostgreSQL 19

The `ghcr.io/simophin/patroni-postgres:pg19` image uses PostgreSQL 19 on
Debian Bookworm and Patroni 4.1.6 with the etcd v3 backend and `etcdctl`.
It includes VectorChord 1.5.0, pgvector 0.8.7, PostGIS, pg_cron, pg_repack, and pgBackRest.
The VectorChord version matches the database image shipped with Immich 4.0.
[Immich 4.0 release notes](https://github.com/immich-app/immich/releases/tag/v4.0.0)

Pull requests build the image on native amd64 and arm64 runners. Builds on the `pg19` branch publish
it under the `pg19` tag. Use this image with PostgreSQL 19 data directories.

For existing Immich databases managed by Patroni, include `vchord` in the
cluster's `shared_preload_libraries`. Follow Immich's extension update and
reindex instructions after changing the installed VectorChord version.
[Immich guide for a pre-existing database](https://docs.immich.app/administration/postgres-standalone/)
