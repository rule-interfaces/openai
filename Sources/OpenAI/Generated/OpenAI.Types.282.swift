public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureExternalStorageProviderResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var tenantId: String
        public var subscriptionId: String
        public var resourceGroup: String
        public var accountName: String
        public var container: String
        public var region: String

        public init(type: String, tenantId: String, subscriptionId: String, resourceGroup: String, accountName: String, container: String, region: String) {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpExternalStorageProviderResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var bucket: String
        public var workloadIdentityProjectNumber: String
        public var workloadIdentityPoolId: String
        public var workloadIdentityProviderId: String
        public var region: String
        public var audience: String

        public init(type: String, bucket: String, workloadIdentityProjectNumber: String, workloadIdentityPoolId: String, workloadIdentityProviderId: String, region: String, audience: String) {
            self.type = type
            self.bucket = bucket
            self.workloadIdentityProjectNumber = workloadIdentityProjectNumber
            self.workloadIdentityPoolId = workloadIdentityPoolId
            self.workloadIdentityProviderId = workloadIdentityProviderId
            self.region = region
            self.audience = audience
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OciExternalStorageProviderResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var tenancyOcid: String
        public var region: String
        public var bucket: String

        public init(type: String, tenancyOcid: String, region: String, bucket: String) {
            self.type = type
            self.tenancyOcid = tenancyOcid
            self.region = region
            self.bucket = bucket
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedCustomEndpointProviderResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpointUrl: String
        public var signingSecretHint: String
        public var signingSecret: String

        public init(type: String, endpointUrl: String, signingSecretHint: String, signingSecret: String) {
            self.type = type
            self.endpointUrl = endpointUrl
            self.signingSecretHint = signingSecretHint
            self.signingSecret = signingSecret
        }
    }
}
