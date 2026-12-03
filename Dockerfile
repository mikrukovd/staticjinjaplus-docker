FROM ubuntu:22.04

ARG SRC_PATH=refs/tags/0.1.1
ARG SRC_SHA256=30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b

RUN apt-get update && apt-get install -y --no-install-recommends \
        python3 \
        python3-pip \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

ADD --checksum=sha256:${SRC_SHA256} \
    https://github.com/MrDave/StaticJinjaPlus/archive/${SRC_PATH}.tar.gz \
    /tmp/src.tar.gz

RUN tar -xzf /tmp/src.tar.gz -C /app --strip-components=1 \
    && rm /tmp/src.tar.gz

RUN pip3 install --no-cache-dir -r requirements.txt

CMD ["python3", "main.py", "--srcpath", "templates_example", "--outpath", "site"]
