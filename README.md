# NyxOS PROD Deployment (nyxos-prod)

Production GitOps repository for NyxOS. Images are never rebuilt for PROD; only immutable image tags/digests verified in nyxos-qa are promoted via Pull Request.

## Approval Gate
Deployments to prod require manual reviewer approval in GitHub Environments (@JuanGuevara90) before executing deploy-prod.yml.