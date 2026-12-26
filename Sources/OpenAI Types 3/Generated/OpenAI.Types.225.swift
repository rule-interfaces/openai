public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDataChannelConfigParam: Hashable, Sendable, JSON.Coded {
        public var allowedClientEvents: OpenAI.LiveDataChannelConfigParam.AllowedClientEvents?
        public var allowedServerEvents: OpenAI.LiveDataChannelConfigParam.AllowedServerEvents?

        public init(allowedClientEvents: OpenAI.LiveDataChannelConfigParam.AllowedClientEvents? = nil, allowedServerEvents: OpenAI.LiveDataChannelConfigParam.AllowedServerEvents? = nil) {
            self.allowedClientEvents = allowedClientEvents
            self.allowedServerEvents = allowedServerEvents
        }
    }
}

extension OpenAI.LiveDataChannelConfigParam.AllowedClientEvents {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveDataChannelConfigParam.AllowedServerEvents {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.LiveAllowedServerEventParam.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.LiveAllowedServerEventParam.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveDataChannelConfigParam {
    public enum AllowedClientEvents: Hashable, Sendable, JSON.Coded {
        indirect case all(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension OpenAI.LiveDataChannelConfigParam {
    public enum AllowedServerEvents: Hashable, Sendable, JSON.Coded {
        indirect case all(String)
        indirect case list([OpenAI.LiveAllowedServerEventParam])
        case other(JSON)
    }
}
