public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionTriggerInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveDecisionTriggerInputParam.TypeValue
        public var eventType: OpenAI.LiveDecisionTriggerInputParam.EventType
        public var decisions: OpenAI.LiveDecisionQuestionsInputParam

        public init(eventType: OpenAI.LiveDecisionTriggerInputParam.EventType, decisions: OpenAI.LiveDecisionQuestionsInputParam) {
            self.eventType = eventType
            self.decisions = decisions
            self.type = .decisions
        }

        private init(type: OpenAI.LiveDecisionTriggerInputParam.TypeValue, eventType: OpenAI.LiveDecisionTriggerInputParam.EventType, decisions: OpenAI.LiveDecisionQuestionsInputParam) {
            self.type = type
            self.eventType = eventType
            self.decisions = decisions
        }
    }
}

extension OpenAI.LiveDecisionTriggerInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveDecisionTriggerInputParam.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "session.input_transcript.delta": .sessionInputTranscriptDelta
            case "session.output_transcript.delta": .sessionOutputTranscriptDelta
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sessionInputTranscriptDelta: "session.input_transcript.delta"
        case .sessionOutputTranscriptDelta: "session.output_transcript.delta"
        case .other(let value): value
        }
    }
}

extension OpenAI.LiveDecisionTriggerInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decisions
    }
}

extension OpenAI.LiveDecisionTriggerInputParam {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sessionInputTranscriptDelta
        case sessionOutputTranscriptDelta
        case other(String)
    }
}
