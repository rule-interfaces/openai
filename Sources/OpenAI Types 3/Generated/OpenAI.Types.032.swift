public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFineTuningCheckpointPermissionResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.FineTuningCheckpointPermission]
        public let object: OpenAI.ListFineTuningCheckpointPermissionResponse.Object
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.FineTuningCheckpointPermission], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(data: [OpenAI.FineTuningCheckpointPermission], object: OpenAI.ListFineTuningCheckpointPermissionResponse.Object, hasMore: Bool, firstId: String?, lastId: String?) {
            self.data = data
            self.object = object
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.ListFineTuningCheckpointPermissionResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ListFineTuningCheckpointPermissionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
