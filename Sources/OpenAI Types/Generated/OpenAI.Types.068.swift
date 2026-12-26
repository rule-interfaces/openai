public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum Item: Hashable, Sendable, JSON.Coded {
        indirect case inputMessage(OpenAI.InputMessage)
        indirect case outputMessage(OpenAI.OutputMessage)
        indirect case fileSearchToolCall(OpenAI.FileSearchToolCall)
        indirect case computerToolCall(OpenAI.ComputerToolCall)
        indirect case computerCallOutputItemParam(OpenAI.ComputerCallOutputItemParam)
        indirect case webSearchToolCall(OpenAI.WebSearchToolCall)
        indirect case functionToolCall(OpenAI.FunctionToolCall)
        indirect case functionCallOutputItemParam(OpenAI.FunctionCallOutputItemParam)
        indirect case toolSearchCallItemParam(OpenAI.ToolSearchCallItemParam)
        indirect case toolSearchOutputItemParam(OpenAI.ToolSearchOutputItemParam)
        indirect case additionalToolsItemParam(OpenAI.AdditionalToolsItemParam)
        indirect case responseConfigurationUpdateItemParam(OpenAI.ResponseConfigurationUpdateItemParam)
        indirect case reasoningItem(OpenAI.ReasoningItem)
        indirect case reasoningDeadlineItemParam(OpenAI.ReasoningDeadlineItemParam)
        indirect case currentTimeReminderItemParam(OpenAI.CurrentTimeReminderItemParam)
        indirect case clockCallItemParam(OpenAI.ClockCallItemParam)
        indirect case clockCallOutputItemParam(OpenAI.ClockCallOutputItemParam)
        indirect case compactionSummaryItemParam(OpenAI.CompactionSummaryItemParam)
        indirect case imageGenToolCall(OpenAI.ImageGenToolCall)
        indirect case codeInterpreterToolCall(OpenAI.CodeInterpreterToolCall)
        indirect case functionShellCallItemParam(OpenAI.FunctionShellCallItemParam)
        indirect case functionShellCallOutputItemParam(OpenAI.FunctionShellCallOutputItemParam)
        indirect case applyPatchToolCallItemParam(OpenAI.ApplyPatchToolCallItemParam)
        indirect case applyPatchToolCallOutputItemParam(OpenAI.ApplyPatchToolCallOutputItemParam)
        indirect case mcpListTools(OpenAI.MCPListTools)
        indirect case mcpApprovalRequest(OpenAI.MCPApprovalRequest)
        indirect case mcpApprovalResponse(OpenAI.MCPApprovalResponse)
        indirect case mcpToolCall(OpenAI.MCPToolCall)
        indirect case customToolCallOutput(OpenAI.Item.CustomToolCallOutput)
        indirect case customToolCall(OpenAI.CustomToolCall)
        case other(JSON)
    }
}

extension OpenAI.Item.CustomToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.Item.CustomToolCallOutput.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Item.CustomToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension OpenAI.Item.CustomToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}

extension OpenAI.Item {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message") && json["role"] == .string("assistant") { return .outputMessage(try OpenAI.OutputMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("additional_tools") && json["role"] == .string("developer") {
                    return .additionalToolsItemParam(try OpenAI.AdditionalToolsItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("computer_call") { return .computerToolCall(try OpenAI.ComputerToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_request") { return .mcpApprovalRequest(try OpenAI.MCPApprovalRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_call") { return .mcpToolCall(try OpenAI.MCPToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search_call") { return .fileSearchToolCall(try OpenAI.FileSearchToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .functionToolCall(try OpenAI.FunctionToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_deadline") { return .reasoningDeadlineItemParam(try OpenAI.ReasoningDeadlineItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call_output") { return .clockCallOutputItemParam(try OpenAI.ClockCallOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter_call") { return .codeInterpreterToolCall(try OpenAI.CodeInterpreterToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch_call") { return .applyPatchToolCallItemParam(try OpenAI.ApplyPatchToolCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .mcpListTools(try OpenAI.MCPListTools.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_response") { return .mcpApprovalResponse(try OpenAI.MCPApprovalResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") { return .customToolCall(try OpenAI.CustomToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_call_output") { return .computerCallOutputItemParam(try OpenAI.ComputerCallOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_call") { return .webSearchToolCall(try OpenAI.WebSearchToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning") { return .reasoningItem(try OpenAI.ReasoningItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("current_time_reminder") { return .currentTimeReminderItemParam(try OpenAI.CurrentTimeReminderItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock_call") { return .clockCallItemParam(try OpenAI.ClockCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation_call") { return .imageGenToolCall(try OpenAI.ImageGenToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call") { return .functionShellCallItemParam(try OpenAI.FunctionShellCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call_output") { return .functionShellCallOutputItemParam(try OpenAI.FunctionShellCallOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch_call_output") {
                    return .applyPatchToolCallOutputItemParam(try OpenAI.ApplyPatchToolCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_tool_call_output") { return .customToolCallOutput(try OpenAI.Item.CustomToolCallOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call_output") { return .functionCallOutputItemParam(try OpenAI.FunctionCallOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_call") { return .toolSearchCallItemParam(try OpenAI.ToolSearchCallItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_output") { return .toolSearchOutputItemParam(try OpenAI.ToolSearchOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .compactionSummaryItemParam(try OpenAI.CompactionSummaryItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("configuration_update") {
                    return .responseConfigurationUpdateItemParam(try OpenAI.ResponseConfigurationUpdateItemParam.coder.parse(json: json))
                }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .inputMessage(try OpenAI.InputMessage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputMessage(let value): try OpenAI.InputMessage.coder.json(value)
                case .outputMessage(let value): try OpenAI.OutputMessage.coder.json(value)
                case .fileSearchToolCall(let value): try OpenAI.FileSearchToolCall.coder.json(value)
                case .computerToolCall(let value): try OpenAI.ComputerToolCall.coder.json(value)
                case .computerCallOutputItemParam(let value): try OpenAI.ComputerCallOutputItemParam.coder.json(value)
                case .webSearchToolCall(let value): try OpenAI.WebSearchToolCall.coder.json(value)
                case .functionToolCall(let value): try OpenAI.FunctionToolCall.coder.json(value)
                case .functionCallOutputItemParam(let value): try OpenAI.FunctionCallOutputItemParam.coder.json(value)
                case .toolSearchCallItemParam(let value): try OpenAI.ToolSearchCallItemParam.coder.json(value)
                case .toolSearchOutputItemParam(let value): try OpenAI.ToolSearchOutputItemParam.coder.json(value)
                case .additionalToolsItemParam(let value): try OpenAI.AdditionalToolsItemParam.coder.json(value)
                case .responseConfigurationUpdateItemParam(let value): try OpenAI.ResponseConfigurationUpdateItemParam.coder.json(value)
                case .reasoningItem(let value): try OpenAI.ReasoningItem.coder.json(value)
                case .reasoningDeadlineItemParam(let value): try OpenAI.ReasoningDeadlineItemParam.coder.json(value)
                case .currentTimeReminderItemParam(let value): try OpenAI.CurrentTimeReminderItemParam.coder.json(value)
                case .clockCallItemParam(let value): try OpenAI.ClockCallItemParam.coder.json(value)
                case .clockCallOutputItemParam(let value): try OpenAI.ClockCallOutputItemParam.coder.json(value)
                case .compactionSummaryItemParam(let value): try OpenAI.CompactionSummaryItemParam.coder.json(value)
                case .imageGenToolCall(let value): try OpenAI.ImageGenToolCall.coder.json(value)
                case .codeInterpreterToolCall(let value): try OpenAI.CodeInterpreterToolCall.coder.json(value)
                case .functionShellCallItemParam(let value): try OpenAI.FunctionShellCallItemParam.coder.json(value)
                case .functionShellCallOutputItemParam(let value): try OpenAI.FunctionShellCallOutputItemParam.coder.json(value)
                case .applyPatchToolCallItemParam(let value): try OpenAI.ApplyPatchToolCallItemParam.coder.json(value)
                case .applyPatchToolCallOutputItemParam(let value): try OpenAI.ApplyPatchToolCallOutputItemParam.coder.json(value)
                case .mcpListTools(let value): try OpenAI.MCPListTools.coder.json(value)
                case .mcpApprovalRequest(let value): try OpenAI.MCPApprovalRequest.coder.json(value)
                case .mcpApprovalResponse(let value): try OpenAI.MCPApprovalResponse.coder.json(value)
                case .mcpToolCall(let value): try OpenAI.MCPToolCall.coder.json(value)
                case .customToolCallOutput(let value): try OpenAI.Item.CustomToolCallOutput.coder.json(value)
                case .customToolCall(let value): try OpenAI.CustomToolCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Item {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.Item.CustomToolCallOutput.TypeValue
        public var callId: String
        public var output: OpenAI.Item.CustomToolCallOutput.Output
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?

        public init(callId: String, output: OpenAI.Item.CustomToolCallOutput.Output, id: String? = nil, caller: OpenAI.ToolCallCallerParam? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.caller = caller
            self.type = .customToolCallOutput
        }

        private init(type: OpenAI.Item.CustomToolCallOutput.TypeValue, callId: String, output: OpenAI.Item.CustomToolCallOutput.Output, id: String?, caller: OpenAI.ToolCallCallerParam?) {
            self.type = type
            self.callId = callId
            self.output = output
            self.id = id
            self.caller = caller
        }
    }
}
