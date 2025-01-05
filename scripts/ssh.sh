#!/usr/bin/env bash

ENV="$1"

echo "Connecting to $ENV database..."

BASTION_IP=$(gcloud secrets versions access latest --secret="$ENV-bastion-ip")
DB_PRIVATE_IP=$(gcloud secrets versions access latest --secret="$ENV-db-private-ip")
DB_USERNAME=$(gcloud beta runtime-config configs variables get-value "$ENV-db-username" --config-name="$ENV-app")
DB_NAME=$(gcloud beta runtime-config configs variables get-value "$ENV-db-name" --config-name="$ENV-app")
DB_PASSWORD=$(gcloud secrets versions access latest --secret="$ENV-db-password")

echo "BASTION_IP=$BASTION_IP" > .db
echo "DB_PRIVATE_IP=$DB_PRIVATE_IP" >> .db
echo "DB_USERNAME=$DB_USERNAME" >> .db
echo "DB_NAME=$DB_NAME" >> .db
echo "DB_PASSWORD=$DB_PASSWORD" >> .db

echo "Bastion IP: $BASTION_IP"
echo "DB Private IP: $DB_PRIVATE_IP"
echo "DB Username: $DB_USERNAME"
echo "DB Name: $DB_NAME"

# Function to connect to the dev database
connect_db() {
  if [ ! -f ".$ENV-bastion-ssh-key.pem" ]; then
    # get the dev bastion SSH key
    gcloud secrets versions access latest --secret=$ENV-bastion-ssh-key > ".$ENV-bastion-ssh-key.pem"
    chmod 0400 ".$ENV-bastion-ssh-key.pem"
    
    # Remove old host key
    ssh-keygen -R "$BASTION_IP"
  fi

  

  # Set up SSH tunnel and connect to the database, -L: local, -N: no command
#   ssh -i ".$ENV-bastion-ssh-key.pem" -o StrictHostKeyChecking=no -L 5432:"$DB_PRIVATE_IP":5432 bastion-user@"$BASTION_IP"
  ssh -i ".$ENV-bastion-ssh-key.pem" -o StrictHostKeyChecking=no -L 5432:"$DB_PRIVATE_IP":5432 bastion-user@"$BASTION_IP" -N &
  SSH_PID=$!

  # wait for the tunnel to be established
  sleep 5

  # Connect to the database
  PGPASSWORD=$DB_PASSWORD psql -h 127.0.0.1 -p 5432 -U "$DB_USERNAME" -d "$DB_NAME"

  # Kill the SSH tunnel process
  kill $SSH_PID
}

connect_db
