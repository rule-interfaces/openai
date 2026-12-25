public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpApprovalRequestResourceMcpToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var message: String
        public var name: String?
        public var arguments: JSON?

        public init(type: String, serverLabel: String, message: String, name: String? = nil, arguments: JSON? = nil) {
            self.type = type
            self.serverLabel = serverLabel
            self.message = message
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI {
    public enum ComputerUseApprovalRequestKindResource: Hashable, Sendable, JSON.Coded {
        indirect case computerUseApprovalRequestKindResourceBrowserAuthentication(OpenAI.ComputerUseApprovalRequestKindResourceBrowserAuthentication)
        indirect case computerUseApprovalRequestKindResourceBrowserOriginAccess(OpenAI.ComputerUseApprovalRequestKindResourceBrowserOriginAccess)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("browser_authentication") {
                        return .computerUseApprovalRequestKindResourceBrowserAuthentication(try OpenAI.ComputerUseApprovalRequestKindResourceBrowserAuthentication.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("browser_origin_access") {
                        return .computerUseApprovalRequestKindResourceBrowserOriginAccess(try OpenAI.ComputerUseApprovalRequestKindResourceBrowserOriginAccess.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .computerUseApprovalRequestKindResourceBrowserAuthentication(let value): try OpenAI.ComputerUseApprovalRequestKindResourceBrowserAuthentication.coder.json(value)
                    case .computerUseApprovalRequestKindResourceBrowserOriginAccess(let value): try OpenAI.ComputerUseApprovalRequestKindResourceBrowserOriginAccess.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
