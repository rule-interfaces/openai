public import JSON

extension OpenAI {
    public enum SessionInputParam: Hashable, Sendable, JSON.Coded {
        indirect case sessionInputParamAgentSessionInputSetOutcome(OpenAI.SessionInputParamAgentSessionInputSetOutcome)
        indirect case sessionInputParamAgentSessionInputClearOutcome(OpenAI.SessionInputParamAgentSessionInputClearOutcome)
        indirect case sessionInputParamAgentSessionInputMcpApprovalRequestResult(OpenAI.SessionInputParamAgentSessionInputMcpApprovalRequestResult)
        indirect case sessionInputParamAgentSessionInputComputerUseApprovalRequestResult(OpenAI.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult)
        indirect case sessionInputParamAgentSessionInputMessage(OpenAI.SessionInputParamAgentSessionInputMessage)
        indirect case sessionInputParamAgentSessionInputCancel(OpenAI.SessionInputParamAgentSessionInputCancel)
        indirect case sessionInputParamAgentSessionInputToolResult(OpenAI.SessionInputParamAgentSessionInputToolResult)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("agent.session.input.tool_result") {
                        return .sessionInputParamAgentSessionInputToolResult(try OpenAI.SessionInputParamAgentSessionInputToolResult.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("agent.session.input.mcp_approval_request_result") {
                        return .sessionInputParamAgentSessionInputMcpApprovalRequestResult(try OpenAI.SessionInputParamAgentSessionInputMcpApprovalRequestResult.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("agent.session.input.computer_use_approval_request_result") {
                        return .sessionInputParamAgentSessionInputComputerUseApprovalRequestResult(
                            try OpenAI.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("agent.session.input.set_outcome") {
                        return .sessionInputParamAgentSessionInputSetOutcome(try OpenAI.SessionInputParamAgentSessionInputSetOutcome.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("agent.session.input.message") {
                        return .sessionInputParamAgentSessionInputMessage(try OpenAI.SessionInputParamAgentSessionInputMessage.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("agent.session.input.clear_outcome") {
                        return .sessionInputParamAgentSessionInputClearOutcome(try OpenAI.SessionInputParamAgentSessionInputClearOutcome.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("agent.session.input.cancel") {
                        return .sessionInputParamAgentSessionInputCancel(try OpenAI.SessionInputParamAgentSessionInputCancel.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .sessionInputParamAgentSessionInputSetOutcome(let value): try OpenAI.SessionInputParamAgentSessionInputSetOutcome.coder.json(value)
                    case .sessionInputParamAgentSessionInputClearOutcome(let value): try OpenAI.SessionInputParamAgentSessionInputClearOutcome.coder.json(value)
                    case .sessionInputParamAgentSessionInputMcpApprovalRequestResult(let value): try OpenAI.SessionInputParamAgentSessionInputMcpApprovalRequestResult.coder.json(value)
                    case .sessionInputParamAgentSessionInputComputerUseApprovalRequestResult(let value): try OpenAI.SessionInputParamAgentSessionInputComputerUseApprovalRequestResult.coder.json(value)
                    case .sessionInputParamAgentSessionInputMessage(let value): try OpenAI.SessionInputParamAgentSessionInputMessage.coder.json(value)
                    case .sessionInputParamAgentSessionInputCancel(let value): try OpenAI.SessionInputParamAgentSessionInputCancel.coder.json(value)
                    case .sessionInputParamAgentSessionInputToolResult(let value): try OpenAI.SessionInputParamAgentSessionInputToolResult.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
