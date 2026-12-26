public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamMemory: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolConfigParamMemory.TypeValue
        public var storeId: String?
        public var instructions: String?

        public init(storeId: String? = nil, instructions: String? = nil) {
            self.storeId = storeId
            self.instructions = instructions
            self.type = .memory
        }

        private init(type: OpenAI.AgentToolConfigParamMemory.TypeValue, storeId: String?, instructions: String?) {
            self.type = type
            self.storeId = storeId
            self.instructions = instructions
        }
    }
}

extension OpenAI.AgentToolConfigParamMemory.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolConfigParamMemory {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memory
    }
}
