public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseItemList: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.BetaResponseItemList.Object
        public var data: [OpenAI.BetaItemResource]
        public var hasMore: Bool
        public var firstId: String
        public var lastId: String

        public init(data: [OpenAI.BetaItemResource], hasMore: Bool, firstId: String, lastId: String) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(object: OpenAI.BetaResponseItemList.Object, data: [OpenAI.BetaItemResource], hasMore: Bool, firstId: String, lastId: String) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.BetaResponseItemList.Object {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseItemList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
