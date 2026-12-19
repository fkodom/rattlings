# Rattlings, ready to use: an x86-64 Linux image that holds this repository, Rattle's compiler
# and prechecked proofs as tools/setup.sh fetches them, Bazelisk, and a Bazel cache that is
# warm, so that the first check takes seconds. docs/SANDBOX.md says how to use it.
#
# The compiler in it is the unofficial build that the README's Setup describes: Rattle's
# authors had no part in it.
#
#     docker build -t rattlings .
#     docker run -it --name rattlings rattlings
FROM ubuntu:24.04

LABEL org.opencontainers.image.title="Rattlings" \
      org.opencontainers.image.description="Small exercises for learning Rattle, with an unofficial build of Rattle's compiler. A community project, not a part of Rattle." \
      org.opencontainers.image.source="https://github.com/fkodom/rattlings" \
      org.opencontainers.image.licenses="MIT AND Apache-2.0"

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      build-essential ca-certificates curl git less nano vim-tiny xz-utils \
 && rm -rf /var/lib/apt/lists/*

# The image ubuntu:24.04 has this user already, with the home folder /home/ubuntu.
USER ubuntu
ENV RATTLE_HOME=/home/ubuntu/rattle \
    PATH=/home/ubuntu/.local/bin:$PATH

COPY --chown=ubuntu:ubuntu . /home/ubuntu/rattlings
WORKDIR /home/ubuntu/rattlings

# Clones Rattle, and fetches the compiler, the prechecked proofs and Bazelisk.
RUN tools/setup.sh

# Checks two exercises, which sets up Bazel and Rattle's library. Without this step, the first
# check in a new container would take two minutes.
RUN tools/check-all.sh intro2 functions4 && bazel shutdown

CMD ["bash"]
