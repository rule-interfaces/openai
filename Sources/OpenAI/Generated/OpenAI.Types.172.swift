public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var serverUrl: String?
        public var connectorId: OpenAI.BetaMCPTool.ConnectorId?
        public var tunnelId: String?
        public var authorization: String?
        public var serverDescription: String?
        public var headers: [String: String]?
        public var allowedTools: OpenAI.BetaMCPTool.AllowedTools?
        public var allowedCallers: [OpenAI.BetaMCPTool.AllowedCallers]?
        public var requireApproval: OpenAI.BetaMCPTool.RequireApproval?
        public var deferLoading: Bool?

        public init(
            type: String,
            serverLabel: String,
            serverUrl: String? = nil,
            connectorId: OpenAI.BetaMCPTool.ConnectorId? = nil,
            tunnelId: String? = nil,
            authorization: String? = nil,
            serverDescription: String? = nil,
            headers: [String: String]? = nil,
            allowedTools: OpenAI.BetaMCPTool.AllowedTools? = nil,
            allowedCallers: [OpenAI.BetaMCPTool.AllowedCallers]? = nil,
            requireApproval: OpenAI.BetaMCPTool.RequireApproval? = nil,
            deferLoading: Bool? = nil
        ) {
            self.type = type
            self.serverLabel = serverLabel
            self.serverUrl = serverUrl
            self.connectorId = connectorId
            self.tunnelId = tunnelId
            self.authorization = authorization
            self.serverDescription = serverDescription
            self.headers = headers
            self.allowedTools = allowedTools
            self.allowedCallers = allowedCallers
            self.requireApproval = requireApproval
            self.deferLoading = deferLoading
        }
    }
}

extension OpenAI.BetaMCPTool.RequireApproval {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var always: OpenAI.BetaMCPToolFilter?
        public var never: OpenAI.BetaMCPToolFilter?

        public init(always: OpenAI.BetaMCPToolFilter? = nil, never: OpenAI.BetaMCPToolFilter? = nil) {
            self.always = always
            self.never = never
        }
    }
}

extension OpenAI.BetaMCPTool.RequireApproval {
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

extension OpenAI.BetaMCPTool {
    public enum ConnectorId: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case connectorDropbox
        case connectorGmail
        case connectorGooglecalendar
        case connectorGoogledrive
        case connectorMicrosoftteams
        case connectorOutlookcalendar
        case connectorOutlookemail
        case connectorSharepoint
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "connector_dropbox": .connectorDropbox
                case "connector_gmail": .connectorGmail
                case "connector_googlecalendar": .connectorGooglecalendar
                case "connector_googledrive": .connectorGoogledrive
                case "connector_microsoftteams": .connectorMicrosoftteams
                case "connector_outlookcalendar": .connectorOutlookcalendar
                case "connector_outlookemail": .connectorOutlookemail
                case "connector_sharepoint": .connectorSharepoint
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .connectorDropbox: "connector_dropbox"
            case .connectorGmail: "connector_gmail"
            case .connectorGooglecalendar: "connector_googlecalendar"
            case .connectorGoogledrive: "connector_googledrive"
            case .connectorMicrosoftteams: "connector_microsoftteams"
            case .connectorOutlookcalendar: "connector_outlookcalendar"
            case .connectorOutlookemail: "connector_outlookemail"
            case .connectorSharepoint: "connector_sharepoint"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.BetaMCPTool {
    public enum AllowedTools: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case betaMCPToolFilter(OpenAI.BetaMCPToolFilter)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    if json.isObject { return .betaMCPToolFilter(try OpenAI.BetaMCPToolFilter.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .betaMCPToolFilter(let value): try OpenAI.BetaMCPToolFilter.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaMCPTool {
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

extension OpenAI.BetaMCPTool {
    public enum RequireApproval: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.BetaMCPTool.RequireApproval.Object)
        indirect case choice(OpenAI.BetaMCPTool.RequireApproval.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .object(try OpenAI.BetaMCPTool.RequireApproval.Object.coder.parse(json: json)) }
                    if json.isString && [.string("always"), .string("never")].contains(json) { return .choice(try OpenAI.BetaMCPTool.RequireApproval.Choice.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.BetaMCPTool.RequireApproval.Object.coder.json(value)
                    case .choice(let value): try OpenAI.BetaMCPTool.RequireApproval.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
