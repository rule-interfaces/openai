public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveResponsesDelegationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var responses: OpenAI.LiveResponsesDelegationSettingsInputParam
        public var acknowledgementDelayMs: Int64?

        public init(type: String, responses: OpenAI.LiveResponsesDelegationSettingsInputParam, acknowledgementDelayMs: Int64? = nil) {
            self.type = type
            self.responses = responses
            self.acknowledgementDelayMs = acknowledgementDelayMs
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionsDelegationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var decisions: OpenAI.LiveDecisionsSettingsInputParam
        public var acknowledgementDelayMs: Int64?

        public init(type: String, decisions: OpenAI.LiveDecisionsSettingsInputParam, acknowledgementDelayMs: Int64? = nil) {
            self.type = type
            self.decisions = decisions
            self.acknowledgementDelayMs = acknowledgementDelayMs
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionTriggerInputParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var eventType: OpenAI.LiveDecisionTriggerInputParam.EventType
        public var decisions: OpenAI.LiveDecisionQuestionsInputParam

        public init(type: String, eventType: OpenAI.LiveDecisionTriggerInputParam.EventType, decisions: OpenAI.LiveDecisionQuestionsInputParam) {
            self.type = type
            self.eventType = eventType
            self.decisions = decisions
        }
    }
}

extension OpenAI.LiveDecisionTriggerInputParam {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case sessionInputTranscriptDelta
        case sessionOutputTranscriptDelta
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "session.input_transcript.delta": .sessionInputTranscriptDelta
                case "session.output_transcript.delta": .sessionOutputTranscriptDelta
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .sessionInputTranscriptDelta: "session.input_transcript.delta"
            case .sessionOutputTranscriptDelta: "session.output_transcript.delta"
            case .other(let value): value
            }
        }
    }
}
