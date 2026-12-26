public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceMemory: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolResourceMemory.TypeValue
        public var storeId: String?
        public var memoryStoreId: String?
        public var instructions: String?

        public init(storeId: String? = nil, memoryStoreId: String? = nil, instructions: String? = nil) {
            self.storeId = storeId
            self.memoryStoreId = memoryStoreId
            self.instructions = instructions
            self.type = .memory
        }

        private init(type: OpenAI.PersistedAgentToolResourceMemory.TypeValue, storeId: String?, memoryStoreId: String?, instructions: String?) {
            self.type = type
            self.storeId = storeId
            self.memoryStoreId = memoryStoreId
            self.instructions = instructions
        }
    }
}

extension OpenAI.PersistedAgentToolResourceMemory.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolResourceMemory {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memory
    }
}
