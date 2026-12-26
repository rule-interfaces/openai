public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceComputerUse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolResourceComputerUse.TypeValue
        public var includeScreenshots: Bool

        public init(includeScreenshots: Bool) {
            self.includeScreenshots = includeScreenshots
            self.type = .computerUse
        }

        private init(type: OpenAI.PersistedAgentToolResourceComputerUse.TypeValue, includeScreenshots: Bool) {
            self.type = type
            self.includeScreenshots = includeScreenshots
        }
    }
}

extension OpenAI.PersistedAgentToolResourceComputerUse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolResourceComputerUse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUse = "computer_use"
    }
}
