public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceComputerUse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolResourceComputerUse.TypeValue
        public var includeScreenshots: Bool

        public init(includeScreenshots: Bool) {
            self.includeScreenshots = includeScreenshots
            self.type = .computerUse
        }

        private init(type: OpenAI.AgentToolResourceComputerUse.TypeValue, includeScreenshots: Bool) {
            self.type = type
            self.includeScreenshots = includeScreenshots
        }
    }
}

extension OpenAI.AgentToolResourceComputerUse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolResourceComputerUse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUse = "computer_use"
    }
}
