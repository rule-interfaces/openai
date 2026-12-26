public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.TypeValue
        public let action: OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.Action
        public var selectedOption: String?

        public init(selectedOption: String? = nil) {
            self.selectedOption = selectedOption
            self.type = .browserAuthentication
            self.action = .submit
        }

        private init(
            type: OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.TypeValue,
            action: OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.Action,
            selectedOption: String?
        ) {
            self.type = type
            self.action = action
            self.selectedOption = selectedOption
        }
    }
}

extension OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.Action {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserAuthentication = "browser_authentication"
    }
}

extension OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case submit
    }
}
