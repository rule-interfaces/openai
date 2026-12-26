public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRequiredActionResourceComputerUseApprovalRequest: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionRequiredActionResourceComputerUseApprovalRequest.TypeValue
        public var turnId: String
        public var requestId: String
        public var request: OpenAI.ComputerUseApprovalRequestKindResource

        public init(turnId: String, requestId: String, request: OpenAI.ComputerUseApprovalRequestKindResource) {
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
            self.type = .computerUseApprovalRequest
        }

        private init(type: OpenAI.SessionRequiredActionResourceComputerUseApprovalRequest.TypeValue, turnId: String, requestId: String, request: OpenAI.ComputerUseApprovalRequestKindResource) {
            self.type = type
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
        }
    }
}

extension OpenAI.SessionRequiredActionResourceComputerUseApprovalRequest.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionRequiredActionResourceComputerUseApprovalRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUseApprovalRequest = "computer_use_approval_request"
    }
}
