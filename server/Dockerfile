# Build from the project root with:
# docker build -f server/Dockerfile .

# Build stage
FROM dart:3.14.4 AS build

# Create a minimal workspace that preserves locked server dependency versions.
WORKDIR /app
COPY pubspec.lock .
COPY server server
COPY server_generated server_generated
RUN printf '%s\n' \
  'name: _' \
  'environment:' \
  '  sdk: ^3.12.2' \
  'workspace:' \
  '  - server' \
  '  - server_generated' \
  > pubspec.yaml
RUN dart pub get --offline || dart pub get

# Compile the server bundle without renaming its generated bin/main launcher.
WORKDIR /app/server
RUN dart build cli --target bin/main.dart --output build

# Add a fallback for possibly missing directories.
RUN mkdir -p config web migrations

# Final stage
FROM alpine:3.21
WORKDIR /app

# Runtime libraries needed by compiled Dart binaries and TLS/native packages.
RUN apk add --no-cache ca-certificates libstdc++ libgcc

# Environment variables
ENV runmode=production
ENV serverid=default
ENV logging=normal
ENV role=monolith
ENV PORT=8080

# Copy runtime dependencies
COPY --from=build /runtime/ /

# Copy compiled server executable, wrapper, and native libraries
COPY --from=build /app/server/build/bundle/ ./

# Copy configuration files and resources
COPY --from=build /app/server/config/ config/
COPY --from=build /app/server/web/ web/
COPY --from=build /app/server/migrations/ migrations/

# Required to enable the endpoint log filter in Insights.
COPY --from=build /app/server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml

EXPOSE 8080

# Run the generated bundle entrypoint directly so runtime flags are not mangled.
ENTRYPOINT ["/app/bin/main"]
CMD ["--mode=production", "--server-id=default", "--logging=normal", "--role=monolith"]
