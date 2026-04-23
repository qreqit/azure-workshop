param managedDiskName string = 'az104-disk5'
param location string = resourceGroup().location
param diskSizeInGiB int = 32
param diskSkuName string = 'StandardSSD_LRS'

resource managedDisk 'Microsoft.Compute/disks@2023-04-02' = {
  name: managedDiskName
  location: location
  sku: {
    name: diskSkuName
  }
  properties: {
    creationData: {
      createOption: 'Empty'
    }
    diskSizeGB: diskSizeInGiB
  }
}