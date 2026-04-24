param manageDiskName string = 'az104-disk5'

resource disks_az104_disk1_name_resource 'Microsoft.Compute/disks@2025-01-02' = {
  name: manageDiskName
  location: 'eastus'
  sku: {
    name: 'StandardSSD_LRS'
  }
  properties: {
    creationData: {
      createOption: 'Empty'
    }
    diskSizeGB: 32
    diskIOPSReadWrite: 500
    diskMBpsReadWrite: 60
    encryption: {
      type: 'EncryptionAtRestWithPlatformKey'
    }
    networkAccessPolicy: 'AllowAll'
    publicNetworkAccess: 'Enabled'
    optimizedForFrequentAttach: false
  }
}
