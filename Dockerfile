FROM registry.gitlab.com/thelabnyc/python:3.15@sha256:74e40fbe531a1d275827de67b1ba4d5768c98180f0bd6cd1b060bdb16b6c99fe

RUN mkdir /code
WORKDIR /code

RUN apt-get update && \
    apt-get install -y gettext && \
    rm -rf /var/lib/apt/lists/*

ADD . /code/
RUN uv sync

RUN mkdir /tox
ENV TOX_WORK_DIR='/tox'
