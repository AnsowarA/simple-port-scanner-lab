FROM debian:trixie-slim
RUN apt-get update -qq && apt-get install -y -qq --no-install-recommends g++ cmake make libboost-dev libboost-program-options-dev >/dev/null
WORKDIR /app
COPY . .
RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build -j && cp build/simplePortScanner /usr/local/bin/portscan
