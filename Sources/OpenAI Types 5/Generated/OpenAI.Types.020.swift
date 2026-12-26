public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicDecisionsUsageResponseResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.PublicDecisionsUsageResponseResource.Object
        public var hasMore: Bool
        public var data: [OpenAI.DecisionsUsageBucket]
        public var nextPage: String?

        public init(hasMore: Bool, data: [OpenAI.DecisionsUsageBucket], nextPage: String? = nil) {
            self.hasMore = hasMore
            self.data = data
            self.nextPage = nextPage
            self.object = .page
        }

        private init(object: OpenAI.PublicDecisionsUsageResponseResource.Object, hasMore: Bool, data: [OpenAI.DecisionsUsageBucket], nextPage: String?) {
            self.object = object
            self.hasMore = hasMore
            self.data = data
            self.nextPage = nextPage
        }
    }
}

extension OpenAI.PublicDecisionsUsageResponseResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.PublicDecisionsUsageResponseResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
