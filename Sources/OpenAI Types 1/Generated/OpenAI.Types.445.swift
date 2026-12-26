public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationEnvironmentResourceNone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationEnvironmentResourceNone.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenAI.AutomationEnvironmentResourceNone.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AutomationEnvironmentResourceNone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationEnvironmentResourceNone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
