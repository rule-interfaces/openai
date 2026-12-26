public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalResponseParamBrowserOriginAccessParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.TypeValue
        public var decision: OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.Decision

        public init(decision: OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.Decision) {
            self.decision = decision
            self.type = .browserOriginAccess
        }

        private init(type: OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.TypeValue, decision: OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.Decision) {
            self.type = type
            self.decision = decision
        }
    }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approve": .approve
            case "deny": .deny
            case "cancel": .cancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approve: "approve"
        case .deny: "deny"
        case .cancel: "cancel"
        case .other(let value): value
        }
    }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserOriginAccess = "browser_origin_access"
    }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserOriginAccessParam {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case deny
        case cancel
        case other(String)
    }
}
