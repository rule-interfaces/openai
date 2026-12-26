public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceMemory: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolResourceMemory.TypeValue
        public var storeId: String?
        public var memoryStoreId: String?
        public var instructions: String?

        public init(storeId: String? = nil, memoryStoreId: String? = nil, instructions: String? = nil) {
            self.storeId = storeId
            self.memoryStoreId = memoryStoreId
            self.instructions = instructions
            self.type = .memory
        }

        private init(type: OpenAI.AgentToolResourceMemory.TypeValue, storeId: String?, memoryStoreId: String?, instructions: String?) {
            self.type = type
            self.storeId = storeId
            self.memoryStoreId = memoryStoreId
            self.instructions = instructions
        }
    }
}

extension OpenAI.AgentToolResourceMemory.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolResourceMemory {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memory
    }
}
