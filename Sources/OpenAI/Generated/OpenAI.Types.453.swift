public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserAuthenticationRequestItemResource: Hashable, Sendable, JSON.Coded {
        public var turnId: String
        public var requestId: String
        public var request: OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication
        public var id: String
        public var type: String

        public init(turnId: String, requestId: String, request: OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication, id: String, type: String) {
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
            self.id = id
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalRequestResultItemResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var turnId: String
        public var requestId: String
        public var response: OpenAI.ComputerUseApprovalResponseKindResource

        public init(id: String, type: String, turnId: String, requestId: String, response: OpenAI.ComputerUseApprovalResponseKindResource) {
            self.id = id
            self.type = type
            self.turnId = turnId
            self.requestId = requestId
            self.response = response
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchCallItemResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var turnId: String
        public var status: OpenAI.WebSearchCallItemResource.Status
        public var action: OpenAI.WebSearchActionResource?

        public init(type: String, id: String, turnId: String, status: OpenAI.WebSearchCallItemResource.Status, action: OpenAI.WebSearchActionResource? = nil) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.action = action
        }
    }
}

extension OpenAI.WebSearchCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}
