public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformProviderDeletedResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var deleted: Bool

        public init(object: String, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalStorageListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ExternalStorageResponse]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ExternalStorageResponse], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsExternalStorageProviderParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var bucket: String
        public var roleArn: String

        public init(type: String, bucket: String, roleArn: String) {
            self.type = type
            self.bucket = bucket
            self.roleArn = roleArn
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureExternalStorageProviderParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var tenantId: String
        public var subscriptionId: String
        public var resourceGroup: String
        public var accountName: String
        public var container: String

        public init(type: String, tenantId: String, subscriptionId: String, resourceGroup: String, accountName: String, container: String) {
            self.type = type
            self.tenantId = tenantId
            self.subscriptionId = subscriptionId
            self.resourceGroup = resourceGroup
            self.accountName = accountName
            self.container = container
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpExternalStorageProviderParams: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var bucket: String
        public var workloadIdentityProjectNumber: String
        public var workloadIdentityPoolId: String
        public var workloadIdentityProviderId: String

        public init(type: String, bucket: String, workloadIdentityProjectNumber: String, workloadIdentityPoolId: String, workloadIdentityProviderId: String) {
            self.type = type
            self.bucket = bucket
            self.workloadIdentityProjectNumber = workloadIdentityProjectNumber
            self.workloadIdentityPoolId = workloadIdentityPoolId
            self.workloadIdentityProviderId = workloadIdentityProviderId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OciExternalStorageProviderParams: Hashable, Sendable, JSON.Coded {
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
