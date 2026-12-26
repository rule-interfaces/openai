public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationInvocationSourceResourceManual: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationInvocationSourceResourceManual.TypeValue

        public init() {
            self.type = .manual
        }

        private init(type: OpenAI.AutomationInvocationSourceResourceManual.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AutomationInvocationSourceResourceManual.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationInvocationSourceResourceManual {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manual
    }
}
