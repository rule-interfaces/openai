public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalResponseParamBrowserAuthentication: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.TypeValue
        public var action: OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.Action
        public var fields: [OpenAI.BrowserAuthenticationFieldValueParam]?
        public var selectedOption: String?

        public init(action: OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.Action, fields: [OpenAI.BrowserAuthenticationFieldValueParam]? = nil, selectedOption: String? = nil) {
            self.action = action
            self.fields = fields
            self.selectedOption = selectedOption
            self.type = .browserAuthentication
        }

        private init(
            type: OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.TypeValue,
            action: OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.Action,
            fields: [OpenAI.BrowserAuthenticationFieldValueParam]?,
            selectedOption: String?
        ) {
            self.type = type
            self.action = action
            self.fields = fields
            self.selectedOption = selectedOption
        }
    }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "submit": .submit
            case "cancel": .cancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submit: "submit"
        case .cancel: "cancel"
        case .other(let value): value
        }
    }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserAuthentication = "browser_authentication"
    }
}

extension OpenAI.ComputerUseApprovalResponseParamBrowserAuthentication {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submit
        case cancel
        case other(String)
    }
}
