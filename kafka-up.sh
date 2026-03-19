#!/usr/bin/env bash
set -euo pipefail

export AWS_REGION="us-east-1"
export CLUSTER_NAME="mlops-poc-dev-msk-serverless"

echo "Creating MSK Serverless cluster..."

aws kafka create-cluster-v2 \
  --region "$AWS_REGION" \
  --cluster-name "$CLUSTER_NAME" \
  --serverless '{
    "VpcConfigs": [
      {
        "SubnetIds": ["subnet-061de6209161ca6a7", "subnet-09f6287483edd6c0d"],
        "SecurityGroupIds": ["sg-0b2f59012ff85d984"]
      }
    ],
    "ClientAuthentication": {
      "Sasl": {
        "Iam": {
          "Enabled": true
        }
      }
    }
  }'

echo "Cluster creation started."
