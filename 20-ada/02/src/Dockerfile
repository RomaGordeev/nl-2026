FROM ubuntu:24.04
RUN apt-get update \
    && apt-get install -y --no-install-recommends gnat \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY *.ad? readings.txt ./
RUN gnatmake -gnat2022 -gnata journal.adb
CMD ["./journal"]
