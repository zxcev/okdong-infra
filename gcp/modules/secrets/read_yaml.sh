#!/usr/bin/env bash

set -e
usage() {
    echo "Usage: $0 <yaml_key> <yaml_file>" >&2
}

if ! command -v yq > /dev/null; then
  echo "[Error] yq is not installed." >&2
  exit 1
fi

#################################################
CONFIG_KEY="$1"

FILE_PATH="$2"

#################################################
################### DEBUG #######################
echo "CONFIG_KEY=$CONFIG_KEY" >&2
echo "FILE_PATH=$FILE_PATH" >&2
#################################################

if [[ "$#" != 2 || -z "$CONFIG_KEY" || -z "$FILE_PATH" ]]; then
    usage
    exit 1
fi

if [ ! -f "$FILE_PATH" ]; then
  echo "[Error] $FILE_PATH is not a file." >&2
  exit 1
fi

# if [ ! -r "$CONFIG_KEY" ]; then
#   echo "[Error] $CONFIG_KEY is not readable."
#   exit 1
# fi


# Read a value from a YAML file
# content=$(yq -o json "$CONFIG_KEY" "$FILE_PATH")
# 줄바꿈, 탭이 포함될 경우 JSON Encode 문제
content=$(yq e "$CONFIG_KEY" -o=json "$FILE_PATH" | jq -c)

if [[ -z "$content" ]]; then
    echo "[Error] No content found for key: $CONFIG_KEY" >&2
    exit 1
fi

# Terraform data.external은 무조건 map[string]string만 지원
# {string:string}으로 받아서 DECODE 해서 써야 함

# echo '{"a":1}' NOT OK
# echo '{"a":"1"}' OK
# echo '{"a":["1"]}' NOT OK
# echo '{"a":\"["1"]\"}'
# echo {\"value\":"[\"db-password\",\"discord-webhook-url\",\"email-password\",\"jwt-secret\",\"jwt-refresh-secret\",\"youtube-api-key\"]}"

# Output the result in JSON format
# -a: ASCII Only
# -R: Raw input - don't escape
# -s: slurp == Don't add newline
string_json=$(echo "$content" | jq -aRs)
echo "{\"value\":$string_json}"