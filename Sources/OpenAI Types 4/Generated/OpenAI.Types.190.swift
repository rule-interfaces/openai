public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserAuthenticationRequestItemResource: Hashable, Sendable, JSON.Coded {
        public var turnId: String
        public var requestId: String
        public var request: OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication
        public var id: String
        public let type: OpenAI.BrowserAuthenticationRequestItemResource.TypeValue

        public init(turnId: String, requestId: String, request: OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication, id: String) {
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
            self.id = id
            self.type = .computerUseApprovalRequest
        }

        private init(
            turnId: String,
            requestId: String,
            request: OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication,
            id: String,
            type: OpenAI.BrowserAuthenticationRequestItemResource.TypeValue
        ) {
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
            self.id = id
            self.type = type
        }
    }
}

extension OpenAI.BrowserAuthenticationRequestItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BrowserAuthenticationRequestItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUseApprovalRequest = "computer_use_approval_request"
    }
}
