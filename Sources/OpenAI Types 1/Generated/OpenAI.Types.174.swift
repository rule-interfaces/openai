public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureExternalStorageProviderResponse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AzureExternalStorageProviderResponse.TypeValue
        public var tenantId: String
        public var subscriptionId: String
        public var resourceGroup: String
        public var accountName: String
        public var container: String
        public var region: String

        public init(tenantId: String, subscriptionId: String, resourceGroup: String, accountName: String, container: String, region: String) {
            self.tenantId = tenantId
            self.subscriptionId = subscriptionId
            self.resourceGroup = resourceGroup
            self.accountName = accountName
            self.container = container
            self.region = region
            self.type = .azure
        }

        private init(
            type: OpenAI.AzureExternalStorageProviderResponse.TypeValue,
            tenantId: String,
            subscriptionId: String,
            resourceGroup: String,
            accountName: String,
            container: String,
            region: String
        ) {
            self.type = type
            self.tenantId = tenantId
            self.subscriptionId = subscriptionId
            self.resourceGroup = resourceGroup
            self.accountName = accountName
            self.container = container
            self.region = region
        }
    }
}

extension OpenAI.AzureExternalStorageProviderResponse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AzureExternalStorageProviderResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure
    }
}
