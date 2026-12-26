public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryStoreList: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.MemoryStoreList.Object
        public var data: [OpenAI.MemoryStoreResource]
        public var hasMore: Bool
        public var next: String?

        public init(data: [OpenAI.MemoryStoreResource], hasMore: Bool, next: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.next = next
            self.object = .page
        }

        private init(object: OpenAI.MemoryStoreList.Object, data: [OpenAI.MemoryStoreResource], hasMore: Bool, next: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI.MemoryStoreList.Object {
    public var description: String { rawValue }
}

extension OpenAI.MemoryStoreList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
