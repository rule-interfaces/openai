public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCreatedByResourceDeveloper: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationCreatedByResourceDeveloper.TypeValue

        public init() {
            self.type = .developer
        }

        private init(type: OpenAI.AutomationCreatedByResourceDeveloper.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AutomationCreatedByResourceDeveloper.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationCreatedByResourceDeveloper {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}
