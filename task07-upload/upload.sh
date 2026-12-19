http://localhost:8082/router/api/v1/system/health#!/usr/bin/env bash
# upload.sh — публикация готового архива в Artifactory
# ВПИШИТЕ свой пароль администратора:
PASSWORD="SJ1991Sh"
VERSION="1.0.0"

curl -u admin:$PASSWORD -T myapp-$VERSION.tar.gz \
  http://localhost:8081/artifactory/myapp-local/myapp/$VERSION/myapp-$VERSION.tar.gz
