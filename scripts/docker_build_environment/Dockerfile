FROM ubuntu:24.04
RUN apt-get update -y && DEBIAN_FRONTEND=noninteractive apt-get install -y git fakeroot make g++ wget libgl1-mesa-dev

RUN set -x \
    && wget https://github.com/Kitware/CMake/releases/download/v3.25.1/cmake-3.25.1-linux-x86_64.tar.gz -O cmake.tar.gz \
    && tar xzf /cmake.tar.gz --directory=/usr/ --strip-components=1 \
    && rm cmake.tar.gz
