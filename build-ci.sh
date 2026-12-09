#!/bin/sh
set -eu

pandoc_ver=2.18
hugo_ver=0.152.2

curl -fsSLo pandoc.tar.gz \
  "https://github.com/jgm/pandoc/releases/download/${pandoc_ver}/pandoc-${pandoc_ver}-linux-amd64.tar.gz"
tar -xzf pandoc.tar.gz
mv "pandoc-${pandoc_ver}/bin/pandoc" .

curl -fsSLo hugo.tar.gz \
  "https://github.com/gohugoio/hugo/releases/download/v${hugo_ver}/hugo_extended_${hugo_ver}_linux-amd64.tar.gz"
tar -xzf hugo.tar.gz hugo
mv hugo hugo-bin

chmod +x hugo-bin pandoc
PATH="$(pwd):$PATH" ./hugo-bin --minify --gc
