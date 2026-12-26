public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveResponsesDelegationUpdateParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveResponsesDelegationUpdateParam.TypeValue
        public var acknowledgementDelayMs: Int64?
        public var responses: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam?

        public init(acknowledgementDelayMs: Int64? = nil, responses: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam? = nil) {
            self.acknowledgementDelayMs = acknowledgementDelayMs
            self.responses = responses
            self.type = .responses
        }

        private init(type: OpenAI.LiveResponsesDelegationUpdateParam.TypeValue, acknowledgementDelayMs: Int64?, responses: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam?) {
            self.type = type
            self.acknowledgementDelayMs = acknowledgementDelayMs
            self.responses = responses
        }
    }
}

extension OpenAI.LiveResponsesDelegationUpdateParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveResponsesDelegationUpdateParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responses
    }
}
