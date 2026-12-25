public import JSON

extension OpenAI {
    public enum ComputerUseApprovalResponseParam: Hashable, Sendable, JSON.Coded {
        indirect case computerUseApprovalResponseParamBrowserAuthentication(OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication)
        indirect case computerUseApprovalResponseParamBrowserOriginAccessParam(OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("browser_origin_access") {
                        return .computerUseApprovalResponseParamBrowserOriginAccessParam(try OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("browser_authentication") {
                        return .computerUseApprovalResponseParamBrowserAuthentication(try OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.coder.parse(json: json))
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
}

extension OpenAI {
    public enum FunctionCallOutputParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.InputContentParam])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.InputContentParam.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.InputContentParam.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
