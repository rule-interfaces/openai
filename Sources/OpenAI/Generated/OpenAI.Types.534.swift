public import JSON
public import JSON_Macros

extension OpenAI {
    public enum OutcomeInput: Hashable, Sendable, JSON.Coded {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalResponseParamBrowserAuthentication: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalResponseParamBrowserOriginAccessParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var decision: OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.Decision

        public init(type: String, decision: OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.Decision) {
            self.type = type
            self.decision = decision
        }
    }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case approve
        case deny
        case cancel
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "approve": .approve
                case "deny": .deny
                case "cancel": .cancel
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .approve: "approve"
            case .deny: "deny"
            case .cancel: "cancel"
            case .other(let value): value
            }
        }
    }
}
