SURNAME="kadyliak"
NAME="sofiia"
VARIANT="09"

RESOURCE_GROUP_NAME="rg-terraform-state-lab3"
STORAGE_ACCOUNT_NAME="tfstate${SURNAME}${VARIANT}" 
CONTAINER_NAME="tf-state-lab3-${SURNAME}-${NAME}-${VARIANT}"

# 1. Створення Resource Group
az group create --name $RESOURCE_GROUP_NAME --location germanywestcentral

# 2. Створення Storage Account
az storage account create --name $STORAGE_ACCOUNT_NAME --resource-group $RESOURCE_GROUP_NAME --location germanywestcentral --sku Standard_LRS --encryption-services blob

# 3. Створення Blob Container
az storage container create --name $CONTAINER_NAME --account-name $STORAGE_ACCOUNT_NAME