
default:
    #!/usr/bin/env bash
    set -euo pipefail
    recipes=$(just --summary | sed 's/ #.*//' | tr ' ' '\n' | sed '/^$/d' | grep -v '^run$')
    selected_recipe=$(echo "$recipes" | fzf --preview 'just --show {}')
    just "$selected_recipe"

build:
  docker build -t my-zephyr-builder:3.7 .

run:
  docker run -it -v `pwd`:/workdir --privileged my-zephyr-builder:3.7 /bin/bash