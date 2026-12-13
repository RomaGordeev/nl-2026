FROM swipl:stable
WORKDIR /app
COPY . .
CMD ["swipl", "-q", "-s", "main.pl", "-g", "main", "-t", "halt"]
