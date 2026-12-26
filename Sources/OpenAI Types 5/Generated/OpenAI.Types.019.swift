public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageResponse.Object
        public var data: [OpenAI.UsageTimeBucket]
        public var hasMore: Bool
        public var nextPage: String?

        public init(data: [OpenAI.UsageTimeBucket], hasMore: Bool, nextPage: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
            self.object = .page
        }

        private init(object: OpenAI.UsageResponse.Object, data: [OpenAI.UsageTimeBucket], hasMore: Bool, nextPage: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
        }
    }
}

extension OpenAI.UsageResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
