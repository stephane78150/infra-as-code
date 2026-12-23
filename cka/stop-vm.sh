az vm deallocate --ids $(az vm list -g cka-labs --query "[].id" -o tsv)
az vm list -g cka-labs -d --query "[].{nom:name, etat:powerState}" -o table