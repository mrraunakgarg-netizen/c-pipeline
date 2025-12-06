FROM gcc:latest

COPY . /app
WORKDIR /app

RUN make

CMD ["./app"]
