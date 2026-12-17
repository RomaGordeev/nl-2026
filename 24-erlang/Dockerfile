FROM erlang:29.1.3

WORKDIR /app
COPY run.sh rebar.config ./
COPY src/ src/
COPY 01/src/ 01/src/
COPY 02/src/ 02/src/
COPY 03/src/ 03/src/

ENTRYPOINT ["sh", "./run.sh"]
CMD ["all"]
