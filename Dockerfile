FROM registry.gitlab.com/thelabnyc/python:3.15@sha256:0e045206ececcdf19240352c98d06646dec01b3ae15f01412eb88e19db44848a

RUN mkdir /code
WORKDIR /code

RUN apt-get update && \
    apt-get install -y gettext && \
    rm -rf /var/lib/apt/lists/*

ADD . /code/
RUN uv sync

RUN mkdir /tox
ENV TOX_WORK_DIR='/tox'
