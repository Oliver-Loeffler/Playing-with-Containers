FROM docker.io/rockylinux/rockylinux:9.8-minimal
COPY payload/baggage.txt payload/baggage.txt
RUN echo "Hello World from Rocky Linux 9.8!" > /hello.txt
RUN cat payload/baggage.txt >> /hello.txt
CMD ["cat", "/hello.txt"]
