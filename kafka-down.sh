#!/usr/bin/env bash

set -e

export AWS_REGION="us-east-1"

echo "Finding MSK cluster..."

CLUSTER_ARN=$(aws kafka list-clusters-v2 \
  --region "$AWS_REGION" \
  --query 'ClusterInfoList[?ClusterName==`mlops-poc-dev-msk-serverless`].ClusterArn' \
  --output text)

if [ -z "$CLUSTER_ARN" ]; then
  echo "No cluster found. Nothing to delete."
  exit 0
fi

echo "Deleting cluster: $CLUSTER_ARN"

aws kafka delete-cluster \
  --region "$AWS_REGION" \
  --cluster-arn "$CLUSTER_ARN"

echo "Deletion started."
