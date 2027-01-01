#!/usr/bin/env bash
set -euo pipefail

git clone --depth 1 --branch stable https://github.com/flutter/flutter.git /tmp/flutter
export PATH="/tmp/flutter/bin:/tmp/flutter/bin/cache/dart-sdk/bin:$PATH"
flutter config --enable-web

cd flutter
flutter pub get
flutter build web --release --base-href / --dart-define="SERVER_URL=${SERVER_URL:-https://echo-5uni.onrender.com/}"
