FROM docker:git

ARG WORKDIR
ARG CLONE_TARGET
ARG GITHUB_REPO
ARG KEY_PATH

WORKDIR $WORKDIR

RUN mkdir /root/.ssh
COPY $KEY_PATH /root/.ssh/id_rsa
RUN ssh -o StrictHostKeyChecking=no github.com; exit 0

RUN git clone git@github.com:$GITHUB_REPO.git $CLONE_TARGET
