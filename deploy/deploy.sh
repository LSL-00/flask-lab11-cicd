#!/usr/bin/env bash
set -euo pipefail
image="$1"
docker pull "$image"
docker rm -f flask-lab11-previous 2>/dev/null || true
if docker container inspect flask-lab11 >/dev/null 2>&1; then
  docker stop flask-lab11
  docker rename flask-lab11 flask-lab11-previous
fi
rollback() {
  docker rm -f flask-lab11 || true
  if docker container inspect flask-lab11-previous >/dev/null 2>&1; then
    docker rename flask-lab11-previous flask-lab11
    docker start flask-lab11
  fi
}
trap rollback ERR
docker run -d --name flask-lab11 --restart unless-stopped -p 8080:8000 "$image"
for i in $(seq 1 30); do
  if curl --noproxy 127.0.0.1 -fsS http://127.0.0.1:8080/health; then
    trap - ERR
    docker rm flask-lab11-previous 2>/dev/null || true
    exit 0
  fi
  sleep 2
done
rollback
trap - ERR
exit 1
