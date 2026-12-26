public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFineTuningJobEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.FineTuningJobEvent]
        public let object: OpenAI.ListFineTuningJobEventsResponse.Object
        public var hasMore: Bool

        public init(data: [OpenAI.FineTuningJobEvent], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
            self.object = .list
        }

        private init(data: [OpenAI.FineTuningJobEvent], object: OpenAI.ListFineTuningJobEventsResponse.Object, hasMore: Bool) {
            self.data = data
            self.object = object
            self.hasMore = hasMore
        }
    }
}

extension OpenAI.ListFineTuningJobEventsResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ListFineTuningJobEventsResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
