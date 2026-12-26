public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureExternalStorageProviderParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AzureExternalStorageProviderParams.TypeValue
        public var tenantId: String
        public var subscriptionId: String
        public var resourceGroup: String
        public var accountName: String
        public var container: String

        public init(tenantId: String, subscriptionId: String, resourceGroup: String, accountName: String, container: String) {
            self.tenantId = tenantId
            self.subscriptionId = subscriptionId
            self.resourceGroup = resourceGroup
            self.accountName = accountName
            self.container = container
            self.type = .azure
        }

        private init(type: OpenAI.AzureExternalStorageProviderParams.TypeValue, tenantId: String, subscriptionId: String, resourceGroup: String, accountName: String, container: String) {
            self.type = type
            self.tenantId = tenantId
            self.subscriptionId = subscriptionId
            self.resourceGroup = resourceGroup
            self.accountName = accountName
            self.container = container
        }
    }
}

extension OpenAI.AzureExternalStorageProviderParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AzureExternalStorageProviderParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure
    }
}
