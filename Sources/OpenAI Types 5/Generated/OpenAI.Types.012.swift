public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicOrganizationCostsResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.PublicOrganizationCostsResource.Object
        public var data: [OpenAI.PublicOrganizationCostBucketModel]
        public var hasMore: Bool
        public var nextPage: String?

        public init(data: [OpenAI.PublicOrganizationCostBucketModel], hasMore: Bool, nextPage: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
            self.object = .page
        }

        private init(object: OpenAI.PublicOrganizationCostsResource.Object, data: [OpenAI.PublicOrganizationCostBucketModel], hasMore: Bool, nextPage: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
        }
    }
}

extension OpenAI.PublicOrganizationCostsResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.PublicOrganizationCostsResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
