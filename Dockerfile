FROM ubuntu:22.04

RUN apt update && \
    apt install -y build-essential cmake git python-is-python3 python3 wget
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

RUN wget -qO- https://get.pnpm.io/install.sh | ENV="$HOME/.dashrc" SHELL="$(which dash)" dash -

ENV PATH=/root/.local/share/pnpm:$PATH PNPM_HOME=/root/.local/share/pnpm
RUN pnpm env use --global 22

RUN wget -qO- https://sh.rustup.rs | sh -s -- -y
ENV PATH=/root/.cargo/bin:$PATH

ADD --link https://github.com/perspective-dev/perspective.git /app
WORKDIR /app
RUN pnpm install

RUN uv venv /venv
ENV PATH=/venv/bin:$PATH PSP_UV=1 VIRTUAL_ENV=/venv
RUN uv pip install -r rust/perspective-python/requirements.txt
