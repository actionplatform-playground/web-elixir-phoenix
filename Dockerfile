FROM elixir:1.20-slim AS build
ENV MIX_ENV=prod
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
RUN mix local.hex --force && mix local.rebar --force
COPY mix.exs mix.lock ./
COPY config ./config
RUN mix deps.get --only prod && mix deps.compile
COPY lib ./lib
RUN mix release

FROM debian:bookworm-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends libstdc++6 openssl libncurses6 ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --system --uid 10001 --home-dir /app --no-create-home app
WORKDIR /app
COPY --from=build --chown=app:app /app/_build/prod/rel/web_elixir_phoenix ./
ENV PORT=8000
EXPOSE 8000
USER app
ENTRYPOINT ["/app/bin/web_elixir_phoenix"]
CMD ["start"]
