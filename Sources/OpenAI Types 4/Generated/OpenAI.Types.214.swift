public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMCPToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveMCPToolInputParam.TypeValue
        public var serverLabel: String?
        public var serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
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
            serverLabel: String? = nil,
            serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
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
            self.type = .mcp
        }

        private init(
            type: OpenAI.LiveMCPToolInputParam.TypeValue,
            serverLabel: String?,
            serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            serverDescription: String?,
            authorization: String?,
            headers: [String: String]?,
            allowedTools: OpenAI.LiveMCPToolInputParam.AllowedTools?,
            requireApproval: OpenAI.LiveMCPToolInputParam.RequireApproval?,
            connectorId: String?,
            tunnelId: String?,
            allowedCallers: [OpenAI.LiveMCPToolInputParam.AllowedCallers]?,
            deferLoading: Bool?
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

extension OpenAI.LiveMCPToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveMCPToolInputParam.AllowedTools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .liveMcpToolFilterParam(try OpenAI.LiveMCPToolFilterParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .liveMcpToolFilterParam(let value): try OpenAI.LiveMCPToolFilterParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveMCPToolInputParam.RequireApproval.Choice {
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

extension OpenAI.LiveMCPToolInputParam.RequireApproval {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .liveMcpRequireApprovalFilterParam(try OpenAI.LiveMCPRequireApprovalFilterParam.coder.parse(json: json)) }
                if json.isString && [.string("always"), .string("never")].contains(json) { return .choice(try OpenAI.LiveMCPToolInputParam.RequireApproval.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveMcpRequireApprovalFilterParam(let value): try OpenAI.LiveMCPRequireApprovalFilterParam.coder.json(value)
                case .choice(let value): try OpenAI.LiveMCPToolInputParam.RequireApproval.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveMCPToolInputParam.RequireApproval {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}

extension OpenAI.LiveMCPToolInputParam.AllowedCallers {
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

extension OpenAI.LiveMCPToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}

extension OpenAI.LiveMCPToolInputParam {
    public enum AllowedTools: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case liveMcpToolFilterParam(OpenAI.LiveMCPToolFilterParam)
        case other(JSON)
    }
}

extension OpenAI.LiveMCPToolInputParam {
    public enum RequireApproval: Hashable, Sendable, JSON.Coded {
        indirect case liveMcpRequireApprovalFilterParam(OpenAI.LiveMCPRequireApprovalFilterParam)
        indirect case choice(OpenAI.LiveMCPToolInputParam.RequireApproval.Choice)
        case other(JSON)
    }
}

extension OpenAI.LiveMCPToolInputParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
