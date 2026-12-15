FROM ubuntu:24.04
RUN apt-get update \
    && apt-get install -y --no-install-recommends gnat \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY *.ad? ./
RUN gnatmake -gnat2022 -gnata hello.adb \
    && gnatmake -gnat2022 -gnata temperature_demo.adb \
    && gnatmake -gnat2022 -gnata features_demo.adb
CMD ["./hello"]
