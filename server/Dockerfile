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

# Compile the server executable.
WORKDIR /app/server
RUN dart build cli --target bin/main.dart --output build
RUN mv build/bundle/bin/main build/bundle/bin/server

# Add a fallback for the copy of possibly missing directories.
RUN mkdir -p config web migrations

# Final stage
FROM alpine:3.21
WORKDIR /app

# Runtime libs needed by Dart AOT / native packages (e.g., argon2/TLS/ICU) on Alpine
RUN apk add --no-cache ca-certificates libstdc++ libgcc

# Environment variables
ENV runmode=production
ENV serverid=default
ENV logging=normal
ENV role=monolith
ENV PORT=8080

# Copy runtime dependencies
COPY --from=build /runtime/ /

# Copy compiled server executable and native libraries
COPY --from=build /app/server/build/bundle/ ./

# Copy configuration files and resources
COPY --from=build /app/server/config/ config/
COPY --from=build /app/server/web/ web/
COPY --from=build /app/server/migrations/ migrations/

# This file is required to enable the endpoint log filter in Insights.
COPY --from=build /app/server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml

# Expose default port
EXPOSE 8080

# Define the entrypoint command
ENTRYPOINT ["sh", "-c", "exec ./bin/server --mode=\"$runmode\" --server-id=\"$serverid\" --logging=\"$logging\" --role=\"$role\""]
