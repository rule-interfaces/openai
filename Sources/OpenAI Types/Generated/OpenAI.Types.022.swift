public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalList: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.EvalList.Object
        public var data: [OpenAI.Eval]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(data: [OpenAI.Eval], firstId: String, lastId: String, hasMore: Bool) {
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
            self.object = .list
        }

        private init(object: OpenAI.EvalList.Object, data: [OpenAI.Eval], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI.EvalList.Object {
    public var description: String { rawValue }
}

extension OpenAI.EvalList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
