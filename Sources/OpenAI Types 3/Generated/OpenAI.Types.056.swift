public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import IETF_RFC_3986
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct MCPToolForm: Hashable, Sendable, Form.Coded {
        public let type: OpenAI.MCPToolForm.TypeValue
        public var serverLabel: String
        public var serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var connectorId: OpenAI.MCPToolForm.ConnectorId?
        public var tunnelId: String?
        public var authorization: String?
        public var serverDescription: String?
        public var headers: [String: String]?
        public var allowedTools: OpenAI.MCPToolForm.AllowedTools?
        public var allowedCallers: [OpenAI.MCPToolForm.AllowedCallers]?
        public var requireApproval: OpenAI.MCPToolForm.RequireApproval?
        public var deferLoading: Bool?

        public init(
            serverLabel: String,
            serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            connectorId: OpenAI.MCPToolForm.ConnectorId? = nil,
            tunnelId: String? = nil,
            authorization: String? = nil,
            serverDescription: String? = nil,
            headers: [String: String]? = nil,
            allowedTools: OpenAI.MCPToolForm.AllowedTools? = nil,
            allowedCallers: [OpenAI.MCPToolForm.AllowedCallers]? = nil,
            requireApproval: OpenAI.MCPToolForm.RequireApproval? = nil,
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
            type: OpenAI.MCPToolForm.TypeValue,
            serverLabel: String,
            serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            connectorId: OpenAI.MCPToolForm.ConnectorId?,
            tunnelId: String?,
            authorization: String?,
            serverDescription: String?,
            headers: [String: String]?,
            allowedTools: OpenAI.MCPToolForm.AllowedTools?,
            allowedCallers: [OpenAI.MCPToolForm.AllowedCallers]?,
            requireApproval: OpenAI.MCPToolForm.RequireApproval?,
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

extension OpenAI.MCPToolForm.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MCPToolForm.ConnectorId {
    public var description: String { rawValue }
}

extension OpenAI.MCPToolForm.AllowedTools {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = OpenAI.read(OpenAI.MCPToolFilterForm.fields, node) { return .mcpToolFilter(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .mcpToolFilter(let value): try OpenAI.MCPToolFilterForm.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAI.MCPToolForm.AllowedCallers {
    public var description: String { rawValue }
}

extension OpenAI.MCPToolForm.RequireApproval.Choice {
    public var description: String { rawValue }
}

extension OpenAI.MCPToolForm.RequireApproval {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(OpenAI.MCPToolForm.RequireApproval.McpToolApprovalFilter.fields, node) { return .mcpToolApprovalFilter(value) }
                if let value = OpenAI.read(OpenAI.MCPToolForm.RequireApproval.Choice.fields, node) { return .choice(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .mcpToolApprovalFilter(let value): try OpenAI.MCPToolForm.RequireApproval.McpToolApprovalFilter.fields.serialize(value, into: &node)
                case .choice(let value): try OpenAI.MCPToolForm.RequireApproval.Choice.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAI.MCPToolForm.RequireApproval {
    @Form(keys: .snake, arrays: .repeated)
    public struct McpToolApprovalFilter: Hashable, Sendable, Form.Coded {
        public var always: OpenAI.MCPToolFilterForm?
        public var never: OpenAI.MCPToolFilterForm?

        public init(always: OpenAI.MCPToolFilterForm? = nil, never: OpenAI.MCPToolFilterForm? = nil) {
            self.always = always
            self.never = never
        }
    }
}

extension OpenAI.MCPToolForm.RequireApproval {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
    }
}

extension OpenAI.MCPToolForm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mcp
    }
}

extension OpenAI.MCPToolForm {
    public enum ConnectorId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connectorDropbox = "connector_dropbox"
        case connectorGmail = "connector_gmail"
        case connectorGooglecalendar = "connector_googlecalendar"
        case connectorGoogledrive = "connector_googledrive"
        case connectorMicrosoftteams = "connector_microsoftteams"
        case connectorOutlookcalendar = "connector_outlookcalendar"
        case connectorOutlookemail = "connector_outlookemail"
        case connectorSharepoint = "connector_sharepoint"
    }
}

extension OpenAI.MCPToolForm {
    public indirect enum AllowedTools: Hashable, Sendable, Form.Coded {
        case list([String])
        case mcpToolFilter(OpenAI.MCPToolFilterForm)
    }
}

extension OpenAI.MCPToolForm {
    public enum AllowedCallers: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case direct
        case programmatic
    }
}

extension OpenAI.MCPToolForm {
    public indirect enum RequireApproval: Hashable, Sendable, Form.Coded {
        case mcpToolApprovalFilter(OpenAI.MCPToolForm.RequireApproval.McpToolApprovalFilter)
        case choice(OpenAI.MCPToolForm.RequireApproval.Choice)
    }
}
