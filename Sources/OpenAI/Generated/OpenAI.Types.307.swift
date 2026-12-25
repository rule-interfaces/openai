public import JSON

extension OpenAI {
    public enum SessionTurnItemResource: Hashable, Sendable, JSON.Coded {
        indirect case messageItemResource(OpenAI.MessageItemResource)
        indirect case reasoningItemResource(OpenAI.ReasoningItemResource)
        indirect case functionCallItemResource(OpenAI.FunctionCallItemResource)
        indirect case functionCallOutputItemResource(OpenAI.FunctionCallOutputItemResource)
        indirect case agentMessageItemResource(OpenAI.AgentMessageItemResource)
        indirect case mcpCallItemResource(OpenAI.McpCallItemResource)
        indirect case computerUseCallItemResource(OpenAI.ComputerUseCallItemResource)
        indirect case browserAuthenticationRequestItemResource(OpenAI.BrowserAuthenticationRequestItemResource)
        indirect case computerUseApprovalRequestResultItemResource(OpenAI.ComputerUseApprovalRequestResultItemResource)
        indirect case webSearchCallItemResource(OpenAI.WebSearchCallItemResource)
        indirect case commandExecutionItemResource(OpenAI.CommandExecutionItemResource)
        indirect case createSubagentCallItemResource(OpenAI.CreateSubagentCallItemResource)
        indirect case sendSubagentInputCallItemResource(OpenAI.SendSubagentInputCallItemResource)
        indirect case resumeSubagentCallItemResource(OpenAI.ResumeSubagentCallItemResource)
        indirect case waitForSubagentsCallItemResource(OpenAI.WaitForSubagentsCallItemResource)
        indirect case interruptSubagentCallItemResource(OpenAI.InterruptSubagentCallItemResource)
        indirect case closeSubagentCallItemResource(OpenAI.CloseSubagentCallItemResource)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function_call") { return .functionCallItemResource(try OpenAI.FunctionCallItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_call") { return .mcpCallItemResource(try OpenAI.McpCallItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("send_subagent_input_call") {
                        return .sendSubagentInputCallItemResource(try OpenAI.SendSubagentInputCallItemResource.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("agent_message") { return .agentMessageItemResource(try OpenAI.AgentMessageItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("create_subagent_call") { return .createSubagentCallItemResource(try OpenAI.CreateSubagentCallItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("resume_subagent_call") { return .resumeSubagentCallItemResource(try OpenAI.ResumeSubagentCallItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("wait_for_subagents_call") {
                        return .waitForSubagentsCallItemResource(try OpenAI.WaitForSubagentsCallItemResource.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("interrupt_subagent_call") {
                        return .interruptSubagentCallItemResource(try OpenAI.InterruptSubagentCallItemResource.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("close_subagent_call") { return .closeSubagentCallItemResource(try OpenAI.CloseSubagentCallItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("message") { return .messageItemResource(try OpenAI.MessageItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function_call_output") { return .functionCallOutputItemResource(try OpenAI.FunctionCallOutputItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("computer_use_approval_request") {
                        return .browserAuthenticationRequestItemResource(try OpenAI.BrowserAuthenticationRequestItemResource.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("computer_use_approval_request_result") {
                        return .computerUseApprovalRequestResultItemResource(try OpenAI.ComputerUseApprovalRequestResultItemResource.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("command_execution") { return .commandExecutionItemResource(try OpenAI.CommandExecutionItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("reasoning") { return .reasoningItemResource(try OpenAI.ReasoningItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("computer_use_call") { return .computerUseCallItemResource(try OpenAI.ComputerUseCallItemResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("web_search_call") { return .webSearchCallItemResource(try OpenAI.WebSearchCallItemResource.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .messageItemResource(let value): try OpenAI.MessageItemResource.coder.json(value)
                    case .reasoningItemResource(let value): try OpenAI.ReasoningItemResource.coder.json(value)
                    case .functionCallItemResource(let value): try OpenAI.FunctionCallItemResource.coder.json(value)
                    case .functionCallOutputItemResource(let value): try OpenAI.FunctionCallOutputItemResource.coder.json(value)
                    case .agentMessageItemResource(let value): try OpenAI.AgentMessageItemResource.coder.json(value)
                    case .mcpCallItemResource(let value): try OpenAI.McpCallItemResource.coder.json(value)
                    case .computerUseCallItemResource(let value): try OpenAI.ComputerUseCallItemResource.coder.json(value)
                    case .browserAuthenticationRequestItemResource(let value): try OpenAI.BrowserAuthenticationRequestItemResource.coder.json(value)
                    case .computerUseApprovalRequestResultItemResource(let value): try OpenAI.ComputerUseApprovalRequestResultItemResource.coder.json(value)
                    case .webSearchCallItemResource(let value): try OpenAI.WebSearchCallItemResource.coder.json(value)
                    case .commandExecutionItemResource(let value): try OpenAI.CommandExecutionItemResource.coder.json(value)
                    case .createSubagentCallItemResource(let value): try OpenAI.CreateSubagentCallItemResource.coder.json(value)
                    case .sendSubagentInputCallItemResource(let value): try OpenAI.SendSubagentInputCallItemResource.coder.json(value)
                    case .resumeSubagentCallItemResource(let value): try OpenAI.ResumeSubagentCallItemResource.coder.json(value)
                    case .waitForSubagentsCallItemResource(let value): try OpenAI.WaitForSubagentsCallItemResource.coder.json(value)
                    case .interruptSubagentCallItemResource(let value): try OpenAI.InterruptSubagentCallItemResource.coder.json(value)
                    case .closeSubagentCallItemResource(let value): try OpenAI.CloseSubagentCallItemResource.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
