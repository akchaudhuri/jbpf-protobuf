# advaya pin: the Azure Linux 3.0 digest used by our jrtc-apps builds (moving tag upstream).
FROM mcr.microsoft.com/azurelinux/base/core:3.0@sha256:d0364d7a968b9f88631fd0c84b007339d9598b5fcdb2e9bfda0a8c898f7ba742

RUN echo "*** Installing packages"
RUN tdnf upgrade tdnf --refresh -y
RUN tdnf -y update
RUN tdnf -y install build-essential cmake git
RUN tdnf -y install yaml-cpp-devel yaml-cpp-static boost-devel gcovr clang python3
RUN tdnf -y install doxygen
## clang-format
RUN tdnf -y install clang-tools-extra

RUN tdnf -y install golang ca-certificates jq python3-pip protobuf python3-grpcio
RUN go env -w GOFLAGS=-buildvcs=false
RUN go install github.com/golangci/golangci-lint/cmd/golangci-lint@v1.64.5
ENV PATH="/root/go/bin:${PATH}"

WORKDIR /jbpf-protobuf
COPY . /jbpf-protobuf

# advaya pin: constraints frozen from the 2026-12-09 build (deploy/pins/pip-builder.txt).
RUN pip3 install -r /jbpf-protobuf/3p/nanopb/requirements.txt -c /jbpf-protobuf/deploy/pins/pip-builder.txt
## TODO: We prefer the following rather than above
## But the protobuf 3.20 is a hard requirement which is not available on ubuntu 22.04 through apt.
## RUN tdnf install -y python3-protobuf python3-grpcio

ENTRYPOINT [ "/jbpf-protobuf/deploy/entrypoint.sh" ]
