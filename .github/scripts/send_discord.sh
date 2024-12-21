#!/usr/bin/env bash

set -e

STATUS="$1"
RESOURCE_NAME="$2"
REPOSITORY="$3"
GITHUB_ACRTION_URL="$4"
ACTOR="$5"
DISCORD_WEBHOOK_URL="$6"
JSON_PAYLOAD='{
    "embeds": [
        {
            "color": 0x00FF00,
            "title": "$TITLE",
            "description": "Status: $STATUS",
            "fields": [
                {
                    "name": "Resource Name",
                    "value": "$RESOURCE_NAME"
                },
                {
                    "name": "Repository",
                    "value": "$REPOSITORY"
                },
                {
                    "name": "GitHub Action URL",
                    "value": "$GITHUB_ACRTION_URL"
                },
                {
                    "name": "Actor",
                    "value": "$ACTOR"
                }
            ]
        }
    ]
}'

# Send a message to Discord
curl -X POST -H "Content-Type: application/json" -d "$JSON_PAYLOAD" "$DISCORD_WEBHOOK_URL"