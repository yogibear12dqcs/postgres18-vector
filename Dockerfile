FROM --platform=linux/amd64 postgres:18

RUN apt-get update && apt-get install -y \
    git build-essential postgresql-server-dev-18

RUN git clone https://github.com/pgvector/pgvector.git \
    && cd pgvector \
    && make \
    && make install