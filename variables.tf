variable "machine_learning_workspace_network_outbound_rule_service_tags" {
  description = <<EOT
Map of machine_learning_workspace_network_outbound_rule_service_tags, attributes below
Required:
    - name
    - port_ranges
    - protocol
    - service_tag
    - workspace_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name         = string
    port_ranges  = string
    protocol     = string
    service_tag  = string
    workspace_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_service_tags : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_service_tags : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_service_tags : (
        contains(["AppConfiguration", "AppService", "AzureActiveDirectory", "AzureAdvancedThreatProtection", "AzureArcInfrastructure", "AzureAttestation", "AzureBackup", "AzureBotService", "AzureContainerRegistry", "AzureCosmosDB", "AzureDataLake", "AzureDevSpaces", "AzureInformationProtection", "AzureIoTHub", "AzureKeyVault", "AzureManagedGrafana", "AzureMonitor", "AzureOpenDatasets", "AzurePlatformDNS", "AzurePlatformIMDS", "AzurePlatformLKM", "AzureResourceManager", "AzureSignalR", "AzureSiteRecovery", "AzureSpringCloud", "AzureStack", "AzureUpdateDelivery", "DataFactoryManagement", "EventHub", "GuestAndHybridManagement", "M365ManagementActivityApi", "M365ManagementActivityApi", "MicrosoftAzureFluidRelay", "MicrosoftCloudAppSecurity", "MicrosoftContainerRegistry", "PowerPlatformInfra", "ServiceBus", "Sql", "Storage", "WindowsAdminCenter", "AppServiceManagement", "AutonomousDevelopmentPlatform", "AzureActiveDirectoryDomainServices", "AzureCloud", "AzureConnectors", "AzureContainerAppsService", "AzureDatabricks", "AzureDeviceUpdate", "AzureEventGrid", "AzureFrontDoor.Frontend", "AzureFrontDoor.Backend", "AzureFrontDoor.FirstParty", "AzureHealthcareAPIs", "AzureLoadBalancer", "AzureMachineLearning", "AzureSphere", "AzureWebPubSub", "BatchNodeManagement", "ChaosStudio", "CognitiveServicesFrontend", "CognitiveServicesManagement", "DataFactory", "Dynamics365ForMarketingEmail", "Dynamics365BusinessCentral", "EOPExternalPublishedIPs", "Internet", "LogicApps", "Marketplace", "MicrosoftDefenderForEndpoint", "PowerBI", "PowerQueryOnline", "ServiceFabric", "SqlManagement", "StorageSyncService", "WindowsVirtualDesktop", "VirtualNetwork"], v.service_tag)
      )
    ])
    error_message = "must be one of: \"AppConfiguration\", \"AppService\", \"AzureActiveDirectory\", \"AzureAdvancedThreatProtection\", \"AzureArcInfrastructure\", \"AzureAttestation\", \"AzureBackup\", \"AzureBotService\", \"AzureContainerRegistry\", \"AzureCosmosDB\", \"AzureDataLake\", \"AzureDevSpaces\", \"AzureInformationProtection\", \"AzureIoTHub\", \"AzureKeyVault\", \"AzureManagedGrafana\", \"AzureMonitor\", \"AzureOpenDatasets\", \"AzurePlatformDNS\", \"AzurePlatformIMDS\", \"AzurePlatformLKM\", \"AzureResourceManager\", \"AzureSignalR\", \"AzureSiteRecovery\", \"AzureSpringCloud\", \"AzureStack\", \"AzureUpdateDelivery\", \"DataFactoryManagement\", \"EventHub\", \"GuestAndHybridManagement\", \"M365ManagementActivityApi\", \"M365ManagementActivityApi\", \"MicrosoftAzureFluidRelay\", \"MicrosoftCloudAppSecurity\", \"MicrosoftContainerRegistry\", \"PowerPlatformInfra\", \"ServiceBus\", \"Sql\", \"Storage\", \"WindowsAdminCenter\", \"AppServiceManagement\", \"AutonomousDevelopmentPlatform\", \"AzureActiveDirectoryDomainServices\", \"AzureCloud\", \"AzureConnectors\", \"AzureContainerAppsService\", \"AzureDatabricks\", \"AzureDeviceUpdate\", \"AzureEventGrid\", \"AzureFrontDoor.Frontend\", \"AzureFrontDoor.Backend\", \"AzureFrontDoor.FirstParty\", \"AzureHealthcareAPIs\", \"AzureLoadBalancer\", \"AzureMachineLearning\", \"AzureSphere\", \"AzureWebPubSub\", \"BatchNodeManagement\", \"ChaosStudio\", \"CognitiveServicesFrontend\", \"CognitiveServicesManagement\", \"DataFactory\", \"Dynamics365ForMarketingEmail\", \"Dynamics365BusinessCentral\", \"EOPExternalPublishedIPs\", \"Internet\", \"LogicApps\", \"Marketplace\", \"MicrosoftDefenderForEndpoint\", \"PowerBI\", \"PowerQueryOnline\", \"ServiceFabric\", \"SqlManagement\", \"StorageSyncService\", \"WindowsVirtualDesktop\", \"VirtualNetwork\""
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_service_tags : (
        contains(["*", "TCP", "UDP", "ICMP"], v.protocol)
      )
    ])
    error_message = "must be one of: \"*\", \"TCP\", \"UDP\", \"ICMP\""
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_service_tags : (
        length(v.port_ranges) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

