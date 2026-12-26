public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageVectorStoresResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageVectorStoresResult.Object
        public var usageBytes: Int64
        public var projectId: String?

        public init(usageBytes: Int64, projectId: String? = nil) {
            self.usageBytes = usageBytes
            self.projectId = projectId
            self.object = .organizationUsageVectorStoresResult
        }

        private init(object: OpenAI.UsageVectorStoresResult.Object, usageBytes: Int64, projectId: String?) {
            self.object = object
            self.usageBytes = usageBytes
            self.projectId = projectId
        }
    }
}

extension OpenAI.UsageVectorStoresResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageVectorStoresResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageVectorStoresResult = "organization.usage.vector_stores.result"
    }
}
