FROM docker.io/library/postgres:19-bookworm

ENV VENV_HOME=/venv
ENV PATH="${VENV_HOME}/bin:${PATH}"

RUN set -eux; \
    vchord_arch=$(dpkg --print-architecture); \
    case "$vchord_arch" in \
        amd64) vchord_sha256=ae2c40877942f4882c7ebb7ef02553e6f2c83d5800ae98bc8a9bdc92342edf9e ;; \
        arm64) vchord_sha256=53d31a55d7591131772fd930507e2cd95c6041a352fd2e37846cf50c76740751 ;; \
        *) echo "Unsupported VectorChord architecture: $vchord_arch" >&2; exit 1 ;; \
    esac; \
    apt-get update; \
    apt-get install --no-install-recommends -y ca-certificates curl; \
    curl --fail --silent --show-error --location --retry 3 \
        --output /tmp/vchord.deb \
        "https://github.com/pgsty/vchord/releases/download/1.5.0/postgresql-19-vchord_1.5.0-1_${vchord_arch}.deb"; \
    echo "$vchord_sha256  /tmp/vchord.deb" | sha256sum --check; \
    apt-get install --no-install-recommends -y \
        etcd-client \
        pgbackrest \
        postgresql-19-cron \
        postgresql-19-pgvector=0.8.7-2.pgdg12+1 \
        postgresql-19-postgis-3 \
        postgresql-19-repack \
        python3-venv \
        /tmp/vchord.deb; \
    python3 -m venv "$VENV_HOME"; \
    pip install --no-cache-dir 'patroni[etcd3]==4.1.6' psycopg2-binary; \
    apt-get purge -y --auto-remove curl; \
    rm -rf /tmp/vchord.deb /var/lib/apt/lists/*

CMD ["postgres", "-c", "shared_preload_libraries=vchord,vector"]
