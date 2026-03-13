FROM ubuntu:24.04
RUN  apt-get update
RUN  apt-get -y install gawk git wget tar bzip2 gcc automake autoconf \
    libhpdf-dev libc6-dev autotools-dev bison flex libtool libbz2-dev \
    libpython3-dev ghostscript libhpdf-dev libmpfrc++-dev \
    build-essential g++ cmake
COPY . /app
RUN  make -C /app/heterorefactor/libraries -j 16
RUN  make -C /app/heterorefactor -j 16
RUN  apt-get -y install time perl-doc man-db
RUN  ln -s /app/heterorefactor/refactoring/build/heterorefactor /usr/bin
