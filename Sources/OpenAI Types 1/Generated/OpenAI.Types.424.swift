public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.TypeValue
        public let action: OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.Action

        public init() {
            self.type = .browserAuthentication
            self.action = .cancel
        }

        private init(
            type: OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.TypeValue,
            action: OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.Action
        ) {
            self.type = type
            self.action = action
        }
    }
}

extension OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.Action {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserAuthentication = "browser_authentication"
    }
}

extension OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}
