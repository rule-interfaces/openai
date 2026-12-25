public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMCPToolInputParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String?
        public var serverUrl: String?
        public var serverDescription: String?
        public var authorization: String?
        public var headers: [String: String]?
        public var allowedTools: OpenAI.LiveMCPToolInputParam.AllowedTools?
        public var requireApproval: OpenAI.LiveMCPToolInputParam.RequireApproval?
        public var connectorId: String?
        public var tunnelId: String?
        public var allowedCallers: [OpenAI.LiveMCPToolInputParam.AllowedCallers]?
        public var deferLoading: Bool?

        public init(
            type: String,
            serverLabel: String? = nil,
            serverUrl: String? = nil,
            serverDescription: String? = nil,
            authorization: String? = nil,
            headers: [String: String]? = nil,
            allowedTools: OpenAI.LiveMCPToolInputParam.AllowedTools? = nil,
            requireApproval: OpenAI.LiveMCPToolInputParam.RequireApproval? = nil,
            connectorId: String? = nil,
            tunnelId: String? = nil,
            allowedCallers: [OpenAI.LiveMCPToolInputParam.AllowedCallers]? = nil,
            deferLoading: Bool? = nil
        ) {
            self.type = type
            self.serverLabel = serverLabel
            self.serverUrl = serverUrl
            self.serverDescription = serverDescription
            self.authorization = authorization
            self.headers = headers
            self.allowedTools = allowedTools
            self.requireApproval = requireApproval
            self.connectorId = connectorId
            self.tunnelId = tunnelId
            self.allowedCallers = allowedCallers
            self.deferLoading = deferLoading
        }
    }
}

extension OpenAI.LiveMCPToolInputParam.RequireApproval {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case always
        case never
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "always": .always
                case "never": .never
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .always: "always"
            case .never: "never"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.LiveMCPToolInputParam {
    public enum AllowedTools: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case liveMCPToolFilterParam(OpenAI.LiveMCPToolFilterParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    if json.isObject { return .liveMCPToolFilterParam(try OpenAI.LiveMCPToolFilterParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .liveMCPToolFilterParam(let value): try OpenAI.LiveMCPToolFilterParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.LiveMCPToolInputParam {
    public enum RequireApproval: Hashable, Sendable, JSON.Coded {
        indirect case liveMCPRequireApprovalFilterParam(OpenAI.LiveMCPRequireApprovalFilterParam)
        indirect case choice(OpenAI.LiveMCPToolInputParam.RequireApproval.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .liveMCPRequireApprovalFilterParam(try OpenAI.LiveMCPRequireApprovalFilterParam.coder.parse(json: json)) }
                    if json.isString && [.string("always"), .string("never")].contains(json) { return .choice(try OpenAI.LiveMCPToolInputParam.RequireApproval.Choice.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveMCPRequireApprovalFilterParam(let value): try OpenAI.LiveMCPRequireApprovalFilterParam.coder.json(value)
                    case .choice(let value): try OpenAI.LiveMCPToolInputParam.RequireApproval.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.LiveMCPToolInputParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case direct
        case programmatic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "direct": .direct
                case "programmatic": .programmatic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .direct: "direct"
            case .programmatic: "programmatic"
            case .other(let value): value
            }
        }
    }
}
