ARG PYTHON_VERSION=3.14
FROM python:${PYTHON_VERSION}-alpine AS build

ARG PROJECT_NAME
ENV PROJECT_NAME=${PROJECT_NAME}

WORKDIR /usr/src/app
COPY README.md pyproject.toml requirements.lock ./
COPY $PROJECT_NAME ./$PROJECT_NAME

RUN python -m venv /opt/venv
ENV PATH=/opt/venv/bin:$PATH
RUN PYTHONDONTWRITEBYTECODE=1 pip install --no-cache-dir -r requirements.lock
RUN pip uninstall -y pip setuptools wheel 2>/dev/null; \
    rm -rf /opt/venv/lib/python*/site-packages/pip* \
           /opt/venv/lib/python*/site-packages/setuptools* \
           /opt/venv/lib/python*/site-packages/pkg_resources \
           /opt/venv/lib/python*/site-packages/_distutils_hack \
           /opt/venv/lib/python*/site-packages/wheel* \
           /opt/venv/bin/pip*

ARG VERSION
RUN echo ${VERSION} > /usr/src/app/VERSION

FROM ghcr.io/dorskfr/base-python:3.14@sha256:e463b2b8b796e8d0f5892df546770d974b5fd4277afa2a23e8a5913794f1cfb4 AS runtime

ARG PROJECT_NAME
ENV PROJECT_NAME=${PROJECT_NAME}
ENV PATH=/opt/venv/bin:$PATH

WORKDIR /usr/src/app
COPY --from=build /opt/venv /opt/venv
COPY --from=build /usr/src/app/$PROJECT_NAME ./$PROJECT_NAME
COPY --from=build /usr/src/app/VERSION ./VERSION

USER 65532
ENTRYPOINT ["python", "-m", "tapodate"]
