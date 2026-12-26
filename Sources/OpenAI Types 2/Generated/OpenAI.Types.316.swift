public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceFunction: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolResourceFunction.TypeValue
        public var name: String
        public var description: String
        public var parameters: JSON
        public var deferLoading: Bool
        public var async: Bool?

        public init(name: String, description: String, parameters: JSON, deferLoading: Bool, async: Bool? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.deferLoading = deferLoading
            self.async = async
            self.type = .function
        }

        private init(type: OpenAI.PersistedAgentToolResourceFunction.TypeValue, name: String, description: String, parameters: JSON, deferLoading: Bool, async: Bool?) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
            self.deferLoading = deferLoading
            self.async = async
        }
    }
}

extension OpenAI.PersistedAgentToolResourceFunction.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolResourceFunction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
