public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamMemory: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolConfigParamMemory.TypeValue
        public var storeId: String?
        public var instructions: String?

        public init(storeId: String? = nil, instructions: String? = nil) {
            self.storeId = storeId
            self.instructions = instructions
            self.type = .memory
        }

        private init(type: OpenAI.PersistedAgentToolConfigParamMemory.TypeValue, storeId: String?, instructions: String?) {
            self.type = type
            self.storeId = storeId
            self.instructions = instructions
        }
    }
}

extension OpenAI.PersistedAgentToolConfigParamMemory.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolConfigParamMemory {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memory
    }
}
