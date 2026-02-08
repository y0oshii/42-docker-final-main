FROM golang:1.22.0

WORKDIR /usr/src/app

COPY go.mod go.sum ./

RUN go mod download 

COPY . .

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o y0oshii

CMD ["./y0oshii"]