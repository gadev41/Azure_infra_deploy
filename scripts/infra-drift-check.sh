#!/bin/bash
set -e
echo " Checking for resource drift..."
az deployment group what-if \
  --resource-group $1 \
  --template-file arm-templates/mainTemplate.json \
  --parameters @parameters/$2.parameters.json \
  --mode Complete







//- script: bash scripts/infra-drift-check.sh $(resourceGroupName) $(environment)
  //  displayName: 'What-If Deployment Test'
