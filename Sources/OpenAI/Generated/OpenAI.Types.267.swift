public import JSON
public import JSON_Macros

extension OpenAI {
    public enum LiveInitialItem: Hashable, Sendable, JSON.Coded {
        indirect case liveInitialDeveloperMessageItemParam(OpenAI.LiveInitialDeveloperMessageItemParam)
        indirect case liveInitialUserMessageItemParam(OpenAI.LiveInitialUserMessageItemParam)
        indirect case liveInitialAssistantMessageItemParam(OpenAI.LiveInitialAssistantMessageItemParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["role"] == .string("developer") { return .liveInitialDeveloperMessageItemParam(try OpenAI.LiveInitialDeveloperMessageItemParam.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("user") { return .liveInitialUserMessageItemParam(try OpenAI.LiveInitialUserMessageItemParam.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("assistant") { return .liveInitialAssistantMessageItemParam(try OpenAI.LiveInitialAssistantMessageItemParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveInitialDeveloperMessageItemParam(let value): try OpenAI.LiveInitialDeveloperMessageItemParam.coder.json(value)
                    case .liveInitialUserMessageItemParam(let value): try OpenAI.LiveInitialUserMessageItemParam.coder.json(value)
                    case .liveInitialAssistantMessageItemParam(let value): try OpenAI.LiveInitialAssistantMessageItemParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveClientConfigParam: Hashable, Sendable, JSON.Coded {
        public var dataChannel: OpenAI.LiveDataChannelConfigParam

        public init(dataChannel: OpenAI.LiveDataChannelConfigParam) {
            self.dataChannel = dataChannel
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpeechWakePolicyParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var vadThreshold: Double?

        public init(type: String, vadThreshold: Double? = nil) {
            self.type = type
            self.vadThreshold = vadThreshold
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSIPTrunk: Hashable, Sendable, JSON.Coded {
        public var providerUrl: String
        public var auth: OpenAI.LiveSIPTrunkAuth
        public var callerNumber: String
        public var audioCodecPreferences: [String]?

        public init(providerUrl: String, auth: OpenAI.LiveSIPTrunkAuth, callerNumber: String, audioCodecPreferences: [String]? = nil) {
            self.providerUrl = providerUrl
            self.auth = auth
            self.callerNumber = callerNumber
            self.audioCodecPreferences = audioCodecPreferences
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
