#!/bin/bash
#   Copyright 2026 NEC Corporation
#
#   Licensed under the Apache License, Version 2.0 (the "License");
#   you may not use this file except in compliance with the License.
#   You may obtain a copy of the License at
#
#       http://www.apache.org/licenses/LICENSE-2.0
#
#   Unless required by applicable law or agreed to in writing, software
#   distributed under the License is distributed on an "AS IS" BASIS,
#   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#   See the License for the specific language governing permissions and
#   limitations under the License.

echo "START $(basename $0)"

SHELL_DIR=$(realpath $(dirname $0))
REPO_ROOT_DIR=$(realpath ${SHELL_DIR}/..)

DOCKER_COMMAND=$(which docker)

# .envがある場合は読込み
if [ -e "${SHELL_DIR}/.env" ]; then
    source "${SHELL_DIR}/.env"
fi

# .envファイル読み込み
ENV_FILE=${REPO_ROOT_DIR}/docker-compose/.env
if [ -e "${ENV_FILE}" ]; then
    echo "LOAD .env"
    grep '^COMPOSE_PROJECT_NAME=' "${ENV_FILE}" > /tmp/${BASENAME}.env.$$
    source /tmp/${BASENAME}.env.$$
    rm /tmp/${BASENAME}.env.$$
fi
if [ -z "${COMPOSE_PROJECT_NAME}" ]; then
    echo "COMPOSE_PROJECT_NAME NOT DEFINED"
    COMPOSE_PROJECT_NAME=docker-compose
fi

ITA_BY_CONTAINERS=(
    "ita-by-ansible-execute:${EXECUTE_INTERVAL_ANSIBLE_EXECUTE:-${EXECUTE_INTERVAL:-3}} "
    "ita-by-ansible-legacy-role-vars-listup:${EXECUTE_INTERVAL_ANSIBLE_LEGACY_ROLE_VARS_LISTUP:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-ansible-legacy-vars-listup:${EXECUTE_INTERVAL_ANSIBLE_LEGACY_VARS_LISTUP:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-ansible-pioneer-vars-listup:${EXECUTE_INTERVAL_ANSIBLE_PIONEER_VARS_LISTUP:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-ansible-towermaster-sync:${EXECUTE_INTERVAL_ANSIBLE_TOWERMASTER_SYNC:-${EXECUTE_INTERVAL:-30}}"
    "ita-by-cicd-for-iac:${EXECUTE_INTERVAL_CICD_FOR_IAC:-${EXECUTE_INTERVAL:-30}}"
    "ita-by-collector:${EXECUTE_INTERVAL_COLLECTOR:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-conductor-regularly:${EXECUTE_INTERVAL_CONDUCTOR_REGULARLY:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-conductor-synchronize:${EXECUTE_INTERVAL_CONDUCTOR_SYNCHRONIZE:-${EXECUTE_INTERVAL:-5}}"
    "ita-by-excel-export-import:${EXECUTE_INTERVAL_EXCEL_EXPORT_IMPORT:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-hostgroup-split:${EXECUTE_INTERVAL_HOSTGROUP_SPLIT:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-menu-create:${EXECUTE_INTERVAL_MENU_CREATE:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-menu-export-import:${EXECUTE_INTERVAL_MENU_EXPORT_IMPORT:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-oase-conclusion:${EXECUTE_INTERVAL_OASE_CONCLUSION:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-terraform-cli-execute:${EXECUTE_INTERVAL_TERRAFORM_CLI_EXECUTE:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-terraform-cli-vars-listup:${EXECUTE_INTERVAL_TERRAFORM_CLI_VARS_LISTUP:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-terraform-cloud-ep-execute:${EXECUTE_INTERVAL_TERRAFORM_CLOUD_EP_EXECUTE:-${EXECUTE_INTERVAL:-10}}"
    "ita-by-terraform-cloud-ep-vars-listup:${EXECUTE_INTERVAL_TERRAFORM_CLOUD_EP_VARS_LISTUP:-${EXECUTE_INTERVAL:-10}}"
)

for CONTAINER in "${ITA_BY_CONTAINERS[@]}"; do
    IFS=":" read CONTENER_NAME CONTENER_EXECUTE_INTERVAL <<< "${CONTAINER}"
    COMPOSE_CONTENER_NAME="${COMPOSE_PROJECT_NAME}-${CONTENER_NAME}-1"
    if [ "$(sudo ${DOCKER_COMMAND} exec -i ${COMPOSE_CONTENER_NAME} bash -c 'ps -ef | grep [e]ntrypoint.sh' | grep -v '<defunct>' | wc -l)" -eq 0 ]; then
        echo "${CONTENER_NAME}: Start the process.."

        sudo ${DOCKER_COMMAND} exec -d \
            -e EXECUTE_INTERVAL=${CONTENER_EXECUTE_INTERVAL} \
            ${COMPOSE_CONTENER_NAME} \
            sh -c 'nohup /exastro/backyard/entrypoint.sh > /proc/1/fd/1 2>&1 &'
        sleep 1
    else
        echo "${CONTENER_NAME}: The process is already running."
    fi
done
