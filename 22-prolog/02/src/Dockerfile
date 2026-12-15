FROM swipl:stable
WORKDIR /app
COPY *.pl ./
ENTRYPOINT ["swipl", "-q", "-s", "main.pl", "-g", "main", "-t", "halt"]
