FROM ubuntu:24.04
RUN apt-get update \
    && apt-get install -y --no-install-recommends gnat \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY *.ad? ./
RUN gnatmake -gnat2022 -gnata station.adb \
    && gnatmake -gnat2022 -gnata snapshot.adb
CMD ["./station"]
