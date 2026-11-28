# Runbook: Refreshing AWS Academy Learner Lab Credentials

AWS Academy Learner Lab issues temporary session credentials (AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, AWS_SESSION_TOKEN) valid for 4 hours.

## 1. Local CLI & Kubernetes Access
1. Start the Learner Lab and wait for the green indicator.
2. Open AWS Details -> AWS CLI: Show and run:

    aws configure set aws_access_key_id "<KEY>"
    aws configure set aws_secret_access_key "<SECRET>"
    aws configure set aws_session_token "<TOKEN>"
    aws configure set region "us-east-1"
    aws eks update-kubeconfig --region us-east-1 --name nyxos-qa-eks

3. Wake EKS Spot nodes with Terraform (eks_desired_size=2) and start any stopped EC2 instances (nyxos-qa-samba-ad, nyxos-qa-bastion).
4. Refresh ticketing-secrets in nyxos-core so ticketing-service can reach DynamoDB, then restart the deployment.

## 2. GitHub Actions Secrets
When running CD deployments from GitHub Actions, update the repository/environment secrets:
- AWS_ACCESS_KEY_ID
- AWS_SECRET_ACCESS_KEY
- AWS_SESSION_TOKEN