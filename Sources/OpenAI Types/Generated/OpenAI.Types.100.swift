public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveResponsesDelegationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveResponsesDelegationParam.TypeValue
        public var responses: OpenAI.LiveResponsesDelegationSettingsInputParam
        public var acknowledgementDelayMs: Int64?

        public init(responses: OpenAI.LiveResponsesDelegationSettingsInputParam, acknowledgementDelayMs: Int64? = nil) {
            self.responses = responses
            self.acknowledgementDelayMs = acknowledgementDelayMs
            self.type = .responses
        }

        private init(type: OpenAI.LiveResponsesDelegationParam.TypeValue, responses: OpenAI.LiveResponsesDelegationSettingsInputParam, acknowledgementDelayMs: Int64?) {
            self.type = type
            self.responses = responses
            self.acknowledgementDelayMs = acknowledgementDelayMs
        }
    }
}

extension OpenAI.LiveResponsesDelegationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveResponsesDelegationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responses
    }
}
