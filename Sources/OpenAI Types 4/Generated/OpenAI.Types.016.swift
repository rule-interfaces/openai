public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItemList: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.EvalRunOutputItemList.Object
        public var data: [OpenAI.EvalRunOutputItem]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(data: [OpenAI.EvalRunOutputItem], firstId: String, lastId: String, hasMore: Bool) {
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
            self.object = .list
        }

        private init(object: OpenAI.EvalRunOutputItemList.Object, data: [OpenAI.EvalRunOutputItem], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI.EvalRunOutputItemList.Object {
    public var description: String { rawValue }
}

extension OpenAI.EvalRunOutputItemList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
