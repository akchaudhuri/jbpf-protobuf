# advaya: defaults name the image built from deploy/azurelinux.Dockerfile in the same build.
ARG builder_image=jbpfp-azurelinux
ARG builder_image_tag=latest
FROM ${builder_image}:${builder_image_tag} AS builder

WORKDIR /jbpf-protobuf/build
RUN cmake .. -DINITIALIZE_SUBMODULES=OFF && make jbpf_protobuf_cli
ENV PATH="$PATH:/jbpf-protobuf/out/bin"

ENTRYPOINT [ "/jbpf-protobuf/deploy/entrypoint.sh", "jbpf_protobuf_cli" ]
