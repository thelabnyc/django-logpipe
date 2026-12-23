FROM registry.gitlab.com/thelabnyc/python:3.15@sha256:7fa7a7a538bc63b55ba5cb41f9e6b3ccc9acca58b75c8a030073f8c2da0d21df

RUN mkdir /code
WORKDIR /code

RUN apt-get update && \
    apt-get install -y gettext && \
    rm -rf /var/lib/apt/lists/*

ADD . /code/
RUN uv sync

RUN mkdir /tox
ENV TOX_WORK_DIR='/tox'
