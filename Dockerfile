# 3.7 LTS
FROM zephyrprojectrtos/zephyr-build:v0.26-branch

USER root
RUN apt-get update && apt-get install -y curl fzf

RUN curl --proto '=https' --tlsv1.2 -sSf https://just.systems/install.sh | bash -s -- --to /usr/local/bin
USER user