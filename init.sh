#!/usr/bin/env bash
set -ex

sed -i -E "s/\{\{host\}\}/${HOST}/g" /etc/teleport.yaml
sed -i -E "s/\{\{domain\}\}/${DOMAIN}/g" /etc/teleport.yaml

exec teleport start --config="/etc/teleport.yaml"
