# Образ OneFlag: self-hosted сервис управления фича-флагами.
#
#   docker build -t oneflag:local .

FROM evilbeaver/onescript:latest

WORKDIR /oneflag

# В образе opm 1.4.1 - он не принимает четырёхсегментные версии вроде entity 3.4.3.1.
# Версия закреплена: opm 1.5.0 разбирает такие версии, но ставит reflector 0.6.1,
# который на OneScript 2.1 падает с «Тип не зарегистрирован (Object)».
RUN opm update opm@1.6.5

# Слой зависимостей меняется реже исходников, поэтому packagedef копируется первым
COPY packagedef ./packagedef
RUN opm install

COPY src ./src
COPY app ./app
COPY demo ./demo
COPY autumn-properties.json ./autumn-properties.json
COPY healthcheck.os ./healthcheck.os

# Хранилище выносится в том: иначе флаги исчезнут вместе с контейнером
RUN mkdir -p /oneflag/data
VOLUME ["/oneflag/data"]

ENV ONEFLAG_PORT=3333 \
    ONEFLAG_STORAGE_KIND=sqlite \
    ONEFLAG_STORAGE=/oneflag/data/oneflag.db

EXPOSE 3333

# Сервер готов, когда прочитал хранилище и отвечает на /healthz
HEALTHCHECK --interval=15s --timeout=10s --start-period=30s --retries=5 \
    CMD oscript /oneflag/healthcheck.os || exit 1

CMD ["oscript", "src/main.os", "serve"]
