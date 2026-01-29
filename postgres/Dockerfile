FROM postgres:15

ENV POSTGRES_DB=marketplace
ENV POSTGRES_USER=workshop
ENV POSTGRES_PASSWORD=workshop

COPY init/*.sql /docker-entrypoint-initdb.d/
