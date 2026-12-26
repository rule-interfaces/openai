public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum BetaItem: Hashable, Sendable, JSON.Coded {
        indirect case betaInputMessage(OpenAI.BetaInputMessage)
        indirect case betaOutputMessage(OpenAI.BetaOutputMessage)
        indirect case betaFileSearchToolCall(OpenAI.BetaFileSearchToolCall)
        indirect case betaComputerToolCall(OpenAI.BetaComputerToolCall)
        indirect case betaComputerCallOutputItemParam(OpenAI.BetaComputerCallOutputItemParam)
        indirect case betaWebSearchToolCall(OpenAI.BetaWebSearchToolCall)
        indirect case betaFunctionToolCall(OpenAI.BetaFunctionToolCall)
        indirect case betaFunctionCallOutputItemParam(OpenAI.BetaFunctionCallOutputItemParam)
        indirect case betaAgentMessageItemParam(OpenAI.BetaAgentMessageItemParam)
        indirect case betaMultiAgentCallItemParam(OpenAI.BetaMultiAgentCallItemParam)
        indirect case betaMultiAgentCallOutputItemParam(OpenAI.BetaMultiAgentCallOutputItemParam)
        indirect case betaToolSearchCallItemParam(OpenAI.BetaToolSearchCallItemParam)
        indirect case betaToolSearchOutputItemParam(OpenAI.BetaToolSearchOutputItemParam)
        indirect case betaAdditionalToolsItemParam(OpenAI.BetaAdditionalToolsItemParam)
        indirect case betaResponseConfigurationUpdateItemParam(OpenAI.BetaResponseConfigurationUpdateItemParam)
        indirect case betaReasoningItem(OpenAI.BetaReasoningItem)
        indirect case betaReasoningDeadlineItemParam(OpenAI.BetaReasoningDeadlineItemParam)
        indirect case betaCurrentTimeReminderItemParam(OpenAI.BetaCurrentTimeReminderItemParam)
        indirect case betaClockCallItemParam(OpenAI.BetaClockCallItemParam)
        indirect case betaClockCallOutputItemParam(OpenAI.BetaClockCallOutputItemParam)
        indirect case betaCompactionSummaryItemParam(OpenAI.BetaCompactionSummaryItemParam)
        indirect case betaImageGenToolCall(OpenAI.BetaImageGenToolCall)
        indirect case betaCodeInterpreterToolCall(OpenAI.BetaCodeInterpreterToolCall)
        indirect case betaFunctionShellCallItemParam(OpenAI.BetaFunctionShellCallItemParam)
        indirect case betaFunctionShellCallOutputItemParam(OpenAI.BetaFunctionShellCallOutputItemParam)
        indirect case betaApplyPatchToolCallItemParam(OpenAI.BetaApplyPatchToolCallItemParam)
        indirect case betaApplyPatchToolCallOutputItemParam(OpenAI.BetaApplyPatchToolCallOutputItemParam)
        indirect case betaMcpListTools(OpenAI.BetaMCPListTools)
        indirect case betaMcpApprovalRequest(OpenAI.BetaMCPApprovalRequest)
        indirect case betaMcpApprovalResponse(OpenAI.BetaMCPApprovalResponse)
        indirect case betaMcpToolCall(OpenAI.BetaMCPToolCall)
        indirect case customToolCallOutput(OpenAI.BetaItem.CustomToolCallOutput)
        indirect case betaCustomToolCall(OpenAI.BetaCustomToolCall)
        case other(JSON)
    }
}

extension OpenAI.BetaItem.CustomToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaItem.CustomToolCallOutput.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.BetaFunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.BetaFunctionAndCustomToolCallOutput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaItem.CustomToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension OpenAI.BetaItem.CustomToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.BetaFunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}

extension OpenAI.BetaItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message") && json["role"] == .string("assistant") { return .betaOutputMessage(try OpenAI.BetaOutputMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("additional_tools") && json["role"] == .string("developer") {
                    return .betaAdditionalToolsItemParam(try OpenAI.BetaAdditionalToolsItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("computer_call") { return .betaComputerToolCall(try OpenAI.BetaComputerToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_request") { return .betaMcpApprovalRequest(try OpenAI.BetaMCPApprovalRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_call") { return .betaMcpToolCall(try OpenAI.BetaMCPToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search_call") { return .betaFileSearchToolCall(try OpenAI.BetaFileSearchToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .betaFunctionToolCall(try OpenAI.BetaFunctionToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent_message") { return .betaAgentMessageItemParam(try OpenAI.BetaAgentMessageItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi_agent_call") { return .betaMultiAgentCallItemParam(try OpenAI.BetaMultiAgentCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi_agent_call_output") {
                    return .betaMultiAgentCallOutputItemParam(try OpenAI.BetaMultiAgentCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning_deadline") { return .betaReasoningDeadlineItemParam(try OpenAI.BetaReasoningDeadlineItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call_output") { return .betaClockCallOutputItemParam(try OpenAI.BetaClockCallOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter_call") { return .betaCodeInterpreterToolCall(try OpenAI.BetaCodeInterpreterToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch_call") { return .betaApplyPatchToolCallItemParam(try OpenAI.BetaApplyPatchToolCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .betaMcpListTools(try OpenAI.BetaMCPListTools.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_response") { return .betaMcpApprovalResponse(try OpenAI.BetaMCPApprovalResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") { return .betaCustomToolCall(try OpenAI.BetaCustomToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_call_output") { return .betaComputerCallOutputItemParam(try OpenAI.BetaComputerCallOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_call") { return .betaWebSearchToolCall(try OpenAI.BetaWebSearchToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning") { return .betaReasoningItem(try OpenAI.BetaReasoningItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("current_time_reminder") { return .betaCurrentTimeReminderItemParam(try OpenAI.BetaCurrentTimeReminderItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call") { return .betaClockCallItemParam(try OpenAI.BetaClockCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation_call") { return .betaImageGenToolCall(try OpenAI.BetaImageGenToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call") { return .betaFunctionShellCallItemParam(try OpenAI.BetaFunctionShellCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call_output") {
                    return .betaFunctionShellCallOutputItemParam(try OpenAI.BetaFunctionShellCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call_output") {
                    return .betaApplyPatchToolCallOutputItemParam(try OpenAI.BetaApplyPatchToolCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_tool_call_output") { return .customToolCallOutput(try OpenAI.BetaItem.CustomToolCallOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call_output") { return .betaFunctionCallOutputItemParam(try OpenAI.BetaFunctionCallOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_call") { return .betaToolSearchCallItemParam(try OpenAI.BetaToolSearchCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_output") { return .betaToolSearchOutputItemParam(try OpenAI.BetaToolSearchOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .betaCompactionSummaryItemParam(try OpenAI.BetaCompactionSummaryItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("configuration_update") {
                    return .betaResponseConfigurationUpdateItemParam(try OpenAI.BetaResponseConfigurationUpdateItemParam.coder.parse(json: json))
                }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .betaInputMessage(try OpenAI.BetaInputMessage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaInputMessage(let value): try OpenAI.BetaInputMessage.coder.json(value)
                case .betaOutputMessage(let value): try OpenAI.BetaOutputMessage.coder.json(value)
                case .betaFileSearchToolCall(let value): try OpenAI.BetaFileSearchToolCall.coder.json(value)
                case .betaComputerToolCall(let value): try OpenAI.BetaComputerToolCall.coder.json(value)
                case .betaComputerCallOutputItemParam(let value): try OpenAI.BetaComputerCallOutputItemParam.coder.json(value)
                case .betaWebSearchToolCall(let value): try OpenAI.BetaWebSearchToolCall.coder.json(value)
                case .betaFunctionToolCall(let value): try OpenAI.BetaFunctionToolCall.coder.json(value)
                case .betaFunctionCallOutputItemParam(let value): try OpenAI.BetaFunctionCallOutputItemParam.coder.json(value)
                case .betaAgentMessageItemParam(let value): try OpenAI.BetaAgentMessageItemParam.coder.json(value)
                case .betaMultiAgentCallItemParam(let value): try OpenAI.BetaMultiAgentCallItemParam.coder.json(value)
                case .betaMultiAgentCallOutputItemParam(let value): try OpenAI.BetaMultiAgentCallOutputItemParam.coder.json(value)
                case .betaToolSearchCallItemParam(let value): try OpenAI.BetaToolSearchCallItemParam.coder.json(value)
                case .betaToolSearchOutputItemParam(let value): try OpenAI.BetaToolSearchOutputItemParam.coder.json(value)
                case .betaAdditionalToolsItemParam(let value): try OpenAI.BetaAdditionalToolsItemParam.coder.json(value)
                case .betaResponseConfigurationUpdateItemParam(let value): try OpenAI.BetaResponseConfigurationUpdateItemParam.coder.json(value)
                case .betaReasoningItem(let value): try OpenAI.BetaReasoningItem.coder.json(value)
                case .betaReasoningDeadlineItemParam(let value): try OpenAI.BetaReasoningDeadlineItemParam.coder.json(value)
                case .betaCurrentTimeReminderItemParam(let value): try OpenAI.BetaCurrentTimeReminderItemParam.coder.json(value)
                case .betaClockCallItemParam(let value): try OpenAI.BetaClockCallItemParam.coder.json(value)
                case .betaClockCallOutputItemParam(let value): try OpenAI.BetaClockCallOutputItemParam.coder.json(value)
                case .betaCompactionSummaryItemParam(let value): try OpenAI.BetaCompactionSummaryItemParam.coder.json(value)
                case .betaImageGenToolCall(let value): try OpenAI.BetaImageGenToolCall.coder.json(value)
                case .betaCodeInterpreterToolCall(let value): try OpenAI.BetaCodeInterpreterToolCall.coder.json(value)
                case .betaFunctionShellCallItemParam(let value): try OpenAI.BetaFunctionShellCallItemParam.coder.json(value)
                case .betaFunctionShellCallOutputItemParam(let value): try OpenAI.BetaFunctionShellCallOutputItemParam.coder.json(value)
                case .betaApplyPatchToolCallItemParam(let value): try OpenAI.BetaApplyPatchToolCallItemParam.coder.json(value)
                case .betaApplyPatchToolCallOutputItemParam(let value): try OpenAI.BetaApplyPatchToolCallOutputItemParam.coder.json(value)
                case .betaMcpListTools(let value): try OpenAI.BetaMCPListTools.coder.json(value)
                case .betaMcpApprovalRequest(let value): try OpenAI.BetaMCPApprovalRequest.coder.json(value)
                case .betaMcpApprovalResponse(let value): try OpenAI.BetaMCPApprovalResponse.coder.json(value)
                case .betaMcpToolCall(let value): try OpenAI.BetaMCPToolCall.coder.json(value)
                case .customToolCallOutput(let value): try OpenAI.BetaItem.CustomToolCallOutput.coder.json(value)
                case .betaCustomToolCall(let value): try OpenAI.BetaCustomToolCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaItem.CustomToolCallOutput.TypeValue
        public var callId: String
        public var output: OpenAI.BetaItem.CustomToolCallOutput.Output
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?

        public init(callId: String, output: OpenAI.BetaItem.CustomToolCallOutput.Output, agent: OpenAI.BetaAgentTag? = nil, id: String? = nil, caller: OpenAI.BetaToolCallCallerParam? = nil) {
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
            self.type = .customToolCallOutput
        }

        private init(
            type: OpenAI.BetaItem.CustomToolCallOutput.TypeValue,
            callId: String,
            output: OpenAI.BetaItem.CustomToolCallOutput.Output,
            agent: OpenAI.BetaAgentTag?,
            id: String?,
            caller: OpenAI.BetaToolCallCallerParam?
        ) {
            self.type = type
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
        }
    }
}
