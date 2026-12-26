public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMCPTool.TypeValue
        public var serverLabel: String
        public var serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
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
            serverLabel: String,
            serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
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
            self.type = .mcp
        }

        private init(
            type: OpenAI.BetaMCPTool.TypeValue,
            serverLabel: String,
            serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            connectorId: OpenAI.BetaMCPTool.ConnectorId?,
            tunnelId: String?,
            authorization: String?,
            serverDescription: String?,
            headers: [String: String]?,
            allowedTools: OpenAI.BetaMCPTool.AllowedTools?,
            allowedCallers: [OpenAI.BetaMCPTool.AllowedCallers]?,
            requireApproval: OpenAI.BetaMCPTool.RequireApproval?,
            deferLoading: Bool?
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

extension OpenAI.BetaMCPTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMCPTool.ConnectorId {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAI.BetaMCPTool.AllowedTools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .betaMcpToolFilter(try OpenAI.BetaMCPToolFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .betaMcpToolFilter(let value): try OpenAI.BetaMCPToolFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaMCPTool.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaMCPTool.RequireApproval.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaMCPTool.RequireApproval {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .mcpToolApprovalFilter(try OpenAI.BetaMCPTool.RequireApproval.McpToolApprovalFilter.coder.parse(json: json)) }
                if json.isString && [.string("always"), .string("never")].contains(json) { return .choice(try OpenAI.BetaMCPTool.RequireApproval.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mcpToolApprovalFilter(let value): try OpenAI.BetaMCPTool.RequireApproval.McpToolApprovalFilter.coder.json(value)
                case .choice(let value): try OpenAI.BetaMCPTool.RequireApproval.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaMCPTool.RequireApproval {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolApprovalFilter: Hashable, Sendable, JSON.Coded {
        public var always: OpenAI.BetaMCPToolFilter?
        public var never: OpenAI.BetaMCPToolFilter?

        public init(always: OpenAI.BetaMCPToolFilter? = nil, never: OpenAI.BetaMCPToolFilter? = nil) {
            self.always = always
            self.never = never
        }
    }
}

extension OpenAI.BetaMCPTool.RequireApproval {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}

extension OpenAI.BetaMCPTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}

extension OpenAI.BetaMCPTool {
    public enum ConnectorId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connectorDropbox
        case connectorGmail
        case connectorGooglecalendar
        case connectorGoogledrive
        case connectorMicrosoftteams
        case connectorOutlookcalendar
        case connectorOutlookemail
        case connectorSharepoint
        case other(String)
    }
}

extension OpenAI.BetaMCPTool {
    public enum AllowedTools: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case betaMcpToolFilter(OpenAI.BetaMCPToolFilter)
        case other(JSON)
    }
}

extension OpenAI.BetaMCPTool {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}

extension OpenAI.BetaMCPTool {
    public enum RequireApproval: Hashable, Sendable, JSON.Coded {
        indirect case mcpToolApprovalFilter(OpenAI.BetaMCPTool.RequireApproval.McpToolApprovalFilter)
        indirect case choice(OpenAI.BetaMCPTool.RequireApproval.Choice)
        case other(JSON)
    }
}
