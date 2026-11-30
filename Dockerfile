FROM ghcr.io/cirruslabs/android-sdk:36 AS builder
WORKDIR /workspace

COPY gradlew settings.gradle build.gradle gradle.properties ./
COPY gradle/ gradle/
COPY app/build.gradle app/proguard-rules.pro app/
COPY app/src/ app/src/
COPY resources/scripts/ci/foss-dev.p12 resources/scripts/ci/foss-dev.p12

COPY resources/scripts/build-foss-apk.sh /usr/local/bin/build-foss-apk
ENV GRADLE_USER_HOME=/gradle-cache
ENTRYPOINT ["sh", "/usr/local/bin/build-foss-apk"]
CMD ["/out"]

FROM builder AS build
ARG BUILD_TIMESTAMP
RUN --mount=type=cache,id=delta-gradle,target=/gradle-cache,sharing=locked \
    sh /usr/local/bin/build-foss-apk /tmp

FROM scratch AS apk
COPY --from=build /tmp/app-foss-debug.apk /
