public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamComputerUse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolConfigParamComputerUse.TypeValue
        public var includeScreenshots: Bool?

        public init(includeScreenshots: Bool? = nil) {
            self.includeScreenshots = includeScreenshots
            self.type = .computerUse
        }

        private init(type: OpenAI.AgentToolConfigParamComputerUse.TypeValue, includeScreenshots: Bool?) {
            self.type = type
            self.includeScreenshots = includeScreenshots
        }
    }
}

extension OpenAI.AgentToolConfigParamComputerUse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolConfigParamComputerUse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUse = "computer_use"
    }
}
