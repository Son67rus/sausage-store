#! /bin/bash
set -xe

sudo rm -rf /opt/sausage-store/static/dist/frontend/

curl -u ${NEXUS_REPO_USER}:${NEXUS_REPO_PASS} -o frontend.tar.gz ${NEXUS_REPO_URL}/repository/${NEXUS_REPO_FRONTEND_NAME}/${VERSION}/sausage-store-${VERSION}.tar.gz
tar -xf frontend.tar.gz
sudo cp -r ./frontend /opt/sausage-store/static/dist/
sudo systemctl reload nginx
