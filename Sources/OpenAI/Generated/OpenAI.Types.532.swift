public import JSON

extension OpenAI {
    public enum ComputerUseApprovalResponseKindResource: Hashable, Sendable, JSON.Coded {
        indirect case computerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource(OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource)
        indirect case computerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource(OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("browser_authentication") && json["action"] == .string("submit") {
                        return .computerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource(
                            try OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("browser_authentication") && json["action"] == .string("cancel") {
                        return .computerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource(
                            try OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.coder.parse(json: json)
                        )
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .computerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource(let value):
                        try OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource.coder.json(value)
                    case .computerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource(let value):
                        try OpenAI.ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
