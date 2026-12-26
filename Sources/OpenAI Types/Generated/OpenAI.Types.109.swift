public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutomationParamsPeriodic: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateAutomationParamsPeriodic.TypeValue
        public var name: String
        public var target: OpenAI.AutomationTargetParam
        public var expression: String
        public var timezone: String
        public var metadata: [String: String]?

        public init(name: String, target: OpenAI.AutomationTargetParam, expression: String, timezone: String, metadata: [String: String]? = nil) {
            self.name = name
            self.target = target
            self.expression = expression
            self.timezone = timezone
            self.metadata = metadata
            self.type = .periodic
        }

        private init(type: OpenAI.CreateAutomationParamsPeriodic.TypeValue, name: String, target: OpenAI.AutomationTargetParam, expression: String, timezone: String, metadata: [String: String]?) {
            self.type = type
            self.name = name
            self.target = target
            self.expression = expression
            self.timezone = timezone
            self.metadata = metadata
        }
    }
}

extension OpenAI.CreateAutomationParamsPeriodic.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateAutomationParamsPeriodic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case periodic
    }
}
