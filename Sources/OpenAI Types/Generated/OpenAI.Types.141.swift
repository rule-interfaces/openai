public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationInvocationSourceResourceAutomation: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationInvocationSourceResourceAutomation.TypeValue
        public var automation: OpenAI.AutomationResource

        public init(automation: OpenAI.AutomationResource) {
            self.automation = automation
            self.type = .automation
        }

        private init(type: OpenAI.AutomationInvocationSourceResourceAutomation.TypeValue, automation: OpenAI.AutomationResource) {
            self.type = type
            self.automation = automation
        }
    }
}

extension OpenAI.AutomationInvocationSourceResourceAutomation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationInvocationSourceResourceAutomation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automation
    }
}
