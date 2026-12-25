public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionTraceListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.SessionTurnTraceResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.SessionTurnTraceResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.SessionResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.SessionResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    public enum EnvironmentParam: Hashable, Sendable, JSON.Coded {
        indirect case environmentParamNone(OpenAI.EnvironmentParamNone)
        indirect case environmentParamOpenaiHosted(OpenAI.EnvironmentParamOpenaiHosted)
        indirect case environmentParamSelfHosted(OpenAI.EnvironmentParamSelfHosted)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("self_hosted") { return .environmentParamSelfHosted(try OpenAI.EnvironmentParamSelfHosted.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("none") { return .environmentParamNone(try OpenAI.EnvironmentParamNone.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("openai_hosted") { return .environmentParamOpenaiHosted(try OpenAI.EnvironmentParamOpenaiHosted.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .environmentParamNone(let value): try OpenAI.EnvironmentParamNone.coder.json(value)
                    case .environmentParamOpenaiHosted(let value): try OpenAI.EnvironmentParamOpenaiHosted.coder.json(value)
                    case .environmentParamSelfHosted(let value): try OpenAI.EnvironmentParamSelfHosted.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionExpirationParam: Hashable, Sendable, JSON.Coded {
        public var anchor: String
        public var minutes: Int64

        public init(anchor: String, minutes: Int64) {
            self.anchor = anchor
            self.minutes = minutes
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionBudgetControlParams: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}
