public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputComputerUseApprovalRequestResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult.TypeValue
        public var requestId: String
        public var response: OpenAI.ComputerUseApprovalResponseParam

        public init(requestId: String, response: OpenAI.ComputerUseApprovalResponseParam) {
            self.requestId = requestId
            self.response = response
            self.type = .agentSessionInputComputerUseApprovalRequestResult
        }

        private init(type: OpenAI.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult.TypeValue, requestId: String, response: OpenAI.ComputerUseApprovalResponseParam) {
            self.type = type
            self.requestId = requestId
            self.response = response
        }
    }
}

extension OpenAI.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionInputComputerUseApprovalRequestResult = "agent.session.input.computer_use_approval_request_result"
    }
}
