FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3 xinetd telnetd telnet

RUN echo 'telnet 23/tcp' >> /etc/service

RUN useradd -m user
RUN echo 'user:pass' | chpasswd

COPY ./telnet /etc/xinetd.d/telnet