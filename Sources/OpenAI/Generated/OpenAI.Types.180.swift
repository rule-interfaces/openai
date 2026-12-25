public import JSON

extension OpenAI {
    public enum BetaItemField: Hashable, Sendable, JSON.Coded {
        indirect case betaMessage(OpenAI.BetaMessage)
        indirect case betaProgram(OpenAI.BetaProgram)
        indirect case betaProgramOutput(OpenAI.BetaProgramOutput)
        indirect case betaFunctionToolCall(OpenAI.BetaFunctionToolCall)
        indirect case betaMultiAgentCall(OpenAI.BetaMultiAgentCall)
        indirect case betaMultiAgentCallOutput(OpenAI.BetaMultiAgentCallOutput)
        indirect case betaToolSearchCall(OpenAI.BetaToolSearchCall)
        indirect case betaToolSearchOutput(OpenAI.BetaToolSearchOutput)
        indirect case betaAdditionalTools(OpenAI.BetaAdditionalTools)
        indirect case betaAgentMessage(OpenAI.BetaAgentMessage)
        indirect case betaFunctionToolCallOutput(OpenAI.BetaFunctionToolCallOutput)
        indirect case betaFileSearchToolCall(OpenAI.BetaFileSearchToolCall)
        indirect case betaWebSearchToolCall(OpenAI.BetaWebSearchToolCall)
        indirect case betaImageGenToolCall(OpenAI.BetaImageGenToolCall)
        indirect case betaComputerToolCall(OpenAI.BetaComputerToolCall)
        indirect case betaComputerToolCallOutputResource(OpenAI.BetaComputerToolCallOutputResource)
        indirect case betaReasoningItem(OpenAI.BetaReasoningItem)
        indirect case betaCompactionBody(OpenAI.BetaCompactionBody)
        indirect case betaCodeInterpreterToolCall(OpenAI.BetaCodeInterpreterToolCall)
        indirect case betaFunctionShellCall(OpenAI.BetaFunctionShellCall)
        indirect case betaFunctionShellCallOutput(OpenAI.BetaFunctionShellCallOutput)
        indirect case betaApplyPatchToolCall(OpenAI.BetaApplyPatchToolCall)
        indirect case betaApplyPatchToolCallOutput(OpenAI.BetaApplyPatchToolCallOutput)
        indirect case betaMCPListTools(OpenAI.BetaMCPListTools)
        indirect case betaMCPApprovalRequest(OpenAI.BetaMCPApprovalRequest)
        indirect case betaMCPApprovalResponseResource(OpenAI.BetaMCPApprovalResponseResource)
        indirect case betaMCPToolCall(OpenAI.BetaMCPToolCall)
        indirect case betaCustomToolCall(OpenAI.BetaCustomToolCall)
        indirect case betaCustomToolCallOutput(OpenAI.BetaCustomToolCallOutput)
        indirect case betaResponseConfigurationUpdate(OpenAI.BetaResponseConfigurationUpdate)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("message") { return .betaMessage(try OpenAI.BetaMessage.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("program") { return .betaProgram(try OpenAI.BetaProgram.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("program_output") { return .betaProgramOutput(try OpenAI.BetaProgramOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("multi_agent_call") { return .betaMultiAgentCall(try OpenAI.BetaMultiAgentCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("multi_agent_call_output") { return .betaMultiAgentCallOutput(try OpenAI.BetaMultiAgentCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("tool_search_call") { return .betaToolSearchCall(try OpenAI.BetaToolSearchCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("tool_search_output") { return .betaToolSearchOutput(try OpenAI.BetaToolSearchOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("agent_message") { return .betaAgentMessage(try OpenAI.BetaAgentMessage.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("computer_call") { return .betaComputerToolCall(try OpenAI.BetaComputerToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("computer_call_output") {
                        return .betaComputerToolCallOutputResource(try OpenAI.BetaComputerToolCallOutputResource.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("shell_call") { return .betaFunctionShellCall(try OpenAI.BetaFunctionShellCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("shell_call_output") { return .betaFunctionShellCallOutput(try OpenAI.BetaFunctionShellCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("apply_patch_call") { return .betaApplyPatchToolCall(try OpenAI.BetaApplyPatchToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_approval_request") { return .betaMCPApprovalRequest(try OpenAI.BetaMCPApprovalRequest.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_approval_response") { return .betaMCPApprovalResponseResource(try OpenAI.BetaMCPApprovalResponseResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_call") { return .betaMCPToolCall(try OpenAI.BetaMCPToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function_call") { return .betaFunctionToolCall(try OpenAI.BetaFunctionToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("additional_tools") { return .betaAdditionalTools(try OpenAI.BetaAdditionalTools.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("file_search_call") { return .betaFileSearchToolCall(try OpenAI.BetaFileSearchToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("code_interpreter_call") { return .betaCodeInterpreterToolCall(try OpenAI.BetaCodeInterpreterToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("apply_patch_call_output") { return .betaApplyPatchToolCallOutput(try OpenAI.BetaApplyPatchToolCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_list_tools") { return .betaMCPListTools(try OpenAI.BetaMCPListTools.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_tool_call") { return .betaCustomToolCall(try OpenAI.BetaCustomToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("web_search_call") { return .betaWebSearchToolCall(try OpenAI.BetaWebSearchToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("image_generation_call") { return .betaImageGenToolCall(try OpenAI.BetaImageGenToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("reasoning") { return .betaReasoningItem(try OpenAI.BetaReasoningItem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("compaction") { return .betaCompactionBody(try OpenAI.BetaCompactionBody.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_tool_call_output") { return .betaCustomToolCallOutput(try OpenAI.BetaCustomToolCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function_call_output") { return .betaFunctionToolCallOutput(try OpenAI.BetaFunctionToolCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("configuration_update") { return .betaResponseConfigurationUpdate(try OpenAI.BetaResponseConfigurationUpdate.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaMessage(let value): try OpenAI.BetaMessage.coder.json(value)
                    case .betaProgram(let value): try OpenAI.BetaProgram.coder.json(value)
                    case .betaProgramOutput(let value): try OpenAI.BetaProgramOutput.coder.json(value)
                    case .betaFunctionToolCall(let value): try OpenAI.BetaFunctionToolCall.coder.json(value)
                    case .betaMultiAgentCall(let value): try OpenAI.BetaMultiAgentCall.coder.json(value)
                    case .betaMultiAgentCallOutput(let value): try OpenAI.BetaMultiAgentCallOutput.coder.json(value)
                    case .betaToolSearchCall(let value): try OpenAI.BetaToolSearchCall.coder.json(value)
                    case .betaToolSearchOutput(let value): try OpenAI.BetaToolSearchOutput.coder.json(value)
                    case .betaAdditionalTools(let value): try OpenAI.BetaAdditionalTools.coder.json(value)
                    case .betaAgentMessage(let value): try OpenAI.BetaAgentMessage.coder.json(value)
                    case .betaFunctionToolCallOutput(let value): try OpenAI.BetaFunctionToolCallOutput.coder.json(value)
                    case .betaFileSearchToolCall(let value): try OpenAI.BetaFileSearchToolCall.coder.json(value)
                    case .betaWebSearchToolCall(let value): try OpenAI.BetaWebSearchToolCall.coder.json(value)
                    case .betaImageGenToolCall(let value): try OpenAI.BetaImageGenToolCall.coder.json(value)
                    case .betaComputerToolCall(let value): try OpenAI.BetaComputerToolCall.coder.json(value)
                    case .betaComputerToolCallOutputResource(let value): try OpenAI.BetaComputerToolCallOutputResource.coder.json(value)
                    case .betaReasoningItem(let value): try OpenAI.BetaReasoningItem.coder.json(value)
                    case .betaCompactionBody(let value): try OpenAI.BetaCompactionBody.coder.json(value)
                    case .betaCodeInterpreterToolCall(let value): try OpenAI.BetaCodeInterpreterToolCall.coder.json(value)
                    case .betaFunctionShellCall(let value): try OpenAI.BetaFunctionShellCall.coder.json(value)
                    case .betaFunctionShellCallOutput(let value): try OpenAI.BetaFunctionShellCallOutput.coder.json(value)
                    case .betaApplyPatchToolCall(let value): try OpenAI.BetaApplyPatchToolCall.coder.json(value)
                    case .betaApplyPatchToolCallOutput(let value): try OpenAI.BetaApplyPatchToolCallOutput.coder.json(value)
                    case .betaMCPListTools(let value): try OpenAI.BetaMCPListTools.coder.json(value)
                    case .betaMCPApprovalRequest(let value): try OpenAI.BetaMCPApprovalRequest.coder.json(value)
                    case .betaMCPApprovalResponseResource(let value): try OpenAI.BetaMCPApprovalResponseResource.coder.json(value)
                    case .betaMCPToolCall(let value): try OpenAI.BetaMCPToolCall.coder.json(value)
                    case .betaCustomToolCall(let value): try OpenAI.BetaCustomToolCall.coder.json(value)
                    case .betaCustomToolCallOutput(let value): try OpenAI.BetaCustomToolCallOutput.coder.json(value)
                    case .betaResponseConfigurationUpdate(let value): try OpenAI.BetaResponseConfigurationUpdate.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
