public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalRequestResultItemResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.ComputerUseApprovalRequestResultItemResource.TypeValue
        public var turnId: String
        public var requestId: String
        public var response: OpenAI.ComputerUseApprovalResponseKindResource

        public init(id: String, turnId: String, requestId: String, response: OpenAI.ComputerUseApprovalResponseKindResource) {
            self.id = id
            self.turnId = turnId
            self.requestId = requestId
            self.response = response
            self.type = .computerUseApprovalRequestResult
        }

        private init(id: String, type: OpenAI.ComputerUseApprovalRequestResultItemResource.TypeValue, turnId: String, requestId: String, response: OpenAI.ComputerUseApprovalResponseKindResource) {
            self.id = id
            self.type = type
            self.turnId = turnId
            self.requestId = requestId
            self.response = response
        }
    }
}

extension OpenAI.ComputerUseApprovalRequestResultItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseApprovalRequestResultItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUseApprovalRequestResult = "computer_use_approval_request_result"
    }
}
