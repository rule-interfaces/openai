public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamComputerUse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolConfigParamComputerUse.TypeValue
        public var includeScreenshots: Bool?

        public init(includeScreenshots: Bool? = nil) {
            self.includeScreenshots = includeScreenshots
            self.type = .computerUse
        }

        private init(type: OpenAI.PersistedAgentToolConfigParamComputerUse.TypeValue, includeScreenshots: Bool?) {
            self.type = type
            self.includeScreenshots = includeScreenshots
        }
    }
}

extension OpenAI.PersistedAgentToolConfigParamComputerUse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolConfigParamComputerUse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUse = "computer_use"
    }
}
