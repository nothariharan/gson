#!/bin/sh
# Formats every Java source with the pinned formatter, without needing Maven.
set -e
cd "$(dirname "$0")/.."
find . -name '*.java' -not -path './target/*' -print0 |
  xargs -0 java -jar tools/google-java-format-1.25.2-all-deps.jar --replace
