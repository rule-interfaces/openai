public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum ComputerUseApprovalRequestKindResource: Hashable, Sendable, JSON.Coded {
        indirect case computerUseApprovalRequestKindResourceBrowserAuthentication(OpenAI.ComputerUseApprovalRequestKindResourceBrowserAuthentication)
        indirect case computerUseApprovalRequestKindResourceBrowserOriginAccess(OpenAI.ComputerUseApprovalRequestKindResourceBrowserOriginAccess)
        case other(JSON)
    }
}

extension OpenAI.ComputerUseApprovalRequestKindResource {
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
