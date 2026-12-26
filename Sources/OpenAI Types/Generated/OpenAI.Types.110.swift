public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAutomationParamsOnce: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateAutomationParamsOnce.TypeValue
        public var name: String
        public var target: OpenAI.AutomationTargetParam
        public var runAt: Int64
        public var metadata: [String: String]?

        public init(name: String, target: OpenAI.AutomationTargetParam, runAt: Int64, metadata: [String: String]? = nil) {
            self.name = name
            self.target = target
            self.runAt = runAt
            self.metadata = metadata
            self.type = .once
        }

        private init(type: OpenAI.CreateAutomationParamsOnce.TypeValue, name: String, target: OpenAI.AutomationTargetParam, runAt: Int64, metadata: [String: String]?) {
            self.type = type
            self.name = name
            self.target = target
            self.runAt = runAt
            self.metadata = metadata
        }
    }
}

extension OpenAI.CreateAutomationParamsOnce.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateAutomationParamsOnce {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case once
    }
}
