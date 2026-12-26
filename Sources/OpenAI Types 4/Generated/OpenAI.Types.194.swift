public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum ComputerUseApprovalResponseParam: Hashable, Sendable, JSON.Coded {
        indirect case computerUseApprovalResponseParamBrowserAuthentication(OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication)
        indirect case computerUseApprovalResponseParamBrowserOriginAccessParam(OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam)
        case other(JSON)
    }
}

extension OpenAI.ComputerUseApprovalResponseParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("browser_authentication") {
                    return .computerUseApprovalResponseParamBrowserAuthentication(try OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("browser_origin_access") {
                    return .computerUseApprovalResponseParamBrowserOriginAccessParam(try OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .computerUseApprovalResponseParamBrowserAuthentication(let value): try OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.coder.json(value)
                case .computerUseApprovalResponseParamBrowserOriginAccessParam(let value): try OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
