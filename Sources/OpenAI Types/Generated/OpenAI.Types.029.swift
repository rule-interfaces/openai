public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPaginatedFineTuningJobsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.FineTuningJob]
        public var hasMore: Bool
        public let object: OpenAI.ListPaginatedFineTuningJobsResponse.Object

        public init(data: [OpenAI.FineTuningJob], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
            self.object = .list
        }

        private init(data: [OpenAI.FineTuningJob], hasMore: Bool, object: OpenAI.ListPaginatedFineTuningJobsResponse.Object) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
        }
    }
}

extension OpenAI.ListPaginatedFineTuningJobsResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ListPaginatedFineTuningJobsResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
