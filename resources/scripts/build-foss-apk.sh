#!/bin/sh
set -eu

bash gradlew --no-daemon --build-cache "-PdockerVersionCode=${BUILD_TIMESTAMP:-$(date +%s)}" :app:assembleFossDebug
cp app/build/outputs/apk/foss/debug/app-foss-debug.apk "$1/app-foss-debug.apk"
