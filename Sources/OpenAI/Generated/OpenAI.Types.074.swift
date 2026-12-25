public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveCallAcceptSession: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.ModelIdsLive
        public var type: String
        public var safetyIdentifier: String?
        public var instructions: String?
        public var speechEagerness: OpenAI.LiveCallAcceptSession.SpeechEagerness?
        public var audio: OpenAI.LiveMediaSessionAudioParam?
        public var delegation: OpenAI.LiveCallAcceptSession.Delegation?
        public var triggers: [OpenAI.LiveDecisionTriggerInputParam]?
        public var store: Bool?
        public var input: [OpenAI.LiveInitialItem]?

        public init(
            model: OpenAI.ModelIdsLive,
            type: String,
            safetyIdentifier: String? = nil,
            instructions: String? = nil,
            speechEagerness: OpenAI.LiveCallAcceptSession.SpeechEagerness? = nil,
            audio: OpenAI.LiveMediaSessionAudioParam? = nil,
            delegation: OpenAI.LiveCallAcceptSession.Delegation? = nil,
            triggers: [OpenAI.LiveDecisionTriggerInputParam]? = nil,
            store: Bool? = nil,
            input: [OpenAI.LiveInitialItem]? = nil
        ) {
            self.model = model
            self.type = type
            self.safetyIdentifier = safetyIdentifier
            self.instructions = instructions
            self.speechEagerness = speechEagerness
            self.audio = audio
            self.delegation = delegation
            self.triggers = triggers
            self.store = store
            self.input = input
        }
    }
}

extension OpenAI.LiveCallAcceptSession {
    public enum SpeechEagerness: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.LiveCallAcceptSession {
    public enum Delegation: Hashable, Sendable, JSON.Coded {
        indirect case liveClientDelegationParam(OpenAI.LiveClientDelegationParam)
        indirect case liveResponsesDelegationParam(OpenAI.LiveResponsesDelegationParam)
        indirect case liveDecisionsDelegationParam(OpenAI.LiveDecisionsDelegationParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("responses") { return .liveResponsesDelegationParam(try OpenAI.LiveResponsesDelegationParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("decisions") { return .liveDecisionsDelegationParam(try OpenAI.LiveDecisionsDelegationParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("client") { return .liveClientDelegationParam(try OpenAI.LiveClientDelegationParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveClientDelegationParam(let value): try OpenAI.LiveClientDelegationParam.coder.json(value)
                    case .liveResponsesDelegationParam(let value): try OpenAI.LiveResponsesDelegationParam.coder.json(value)
                    case .liveDecisionsDelegationParam(let value): try OpenAI.LiveDecisionsDelegationParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
