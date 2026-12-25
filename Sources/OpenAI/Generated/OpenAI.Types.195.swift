public import JSON

extension OpenAI {
    public enum ItemResource: Hashable, Sendable, JSON.Coded {
        indirect case inputMessageResource(OpenAI.InputMessageResource)
        indirect case outputMessage(OpenAI.OutputMessage)
        indirect case fileSearchToolCall(OpenAI.FileSearchToolCall)
        indirect case computerToolCall(OpenAI.ComputerToolCall)
        indirect case computerToolCallOutputResource(OpenAI.ComputerToolCallOutputResource)
        indirect case webSearchToolCall(OpenAI.WebSearchToolCall)
        indirect case functionToolCallResource(OpenAI.FunctionToolCallResource)
        indirect case functionToolCallOutputResource(OpenAI.FunctionToolCallOutputResource)
        indirect case toolSearchCall(OpenAI.ToolSearchCall)
        indirect case toolSearchOutput(OpenAI.ToolSearchOutput)
        indirect case additionalTools(OpenAI.AdditionalTools)
        indirect case responseConfigurationUpdate(OpenAI.ResponseConfigurationUpdate)
        indirect case reasoningItem(OpenAI.ReasoningItem)
        indirect case reasoningDeadline(OpenAI.ReasoningDeadline)
        indirect case currentTimeReminder(OpenAI.CurrentTimeReminder)
        indirect case clockCall(OpenAI.ClockCall)
        indirect case clockCallOutput(OpenAI.ClockCallOutput)
        indirect case program(OpenAI.Program)
        indirect case programOutput(OpenAI.ProgramOutput)
        indirect case compactionBody(OpenAI.CompactionBody)
        indirect case imageGenToolCall(OpenAI.ImageGenToolCall)
        indirect case codeInterpreterToolCall(OpenAI.CodeInterpreterToolCall)
        indirect case functionShellCall(OpenAI.FunctionShellCall)
        indirect case functionShellCallOutput(OpenAI.FunctionShellCallOutput)
        indirect case applyPatchToolCall(OpenAI.ApplyPatchToolCall)
        indirect case applyPatchToolCallOutput(OpenAI.ApplyPatchToolCallOutput)
        indirect case mCPListTools(OpenAI.MCPListTools)
        indirect case mCPApprovalRequest(OpenAI.MCPApprovalRequest)
        indirect case mCPApprovalResponseResource(OpenAI.MCPApprovalResponseResource)
        indirect case mCPToolCall(OpenAI.MCPToolCall)
        indirect case customToolCallResource(OpenAI.CustomToolCallResource)
        indirect case customToolCallOutputResource(OpenAI.CustomToolCallOutputResource)
        indirect case videoMetadataCall(OpenAI.VideoMetadataCall)
        indirect case videoReadCall(OpenAI.VideoReadCall)
        indirect case videoMetadataCallOutput(OpenAI.VideoMetadataCallOutput)
        indirect case videoReadCallOutput(OpenAI.VideoReadCallOutput)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("message") && json["role"] == .string("assistant") { return .outputMessage(try OpenAI.OutputMessage.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function_call") { return .functionToolCallResource(try OpenAI.FunctionToolCallResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_tool_call") { return .customToolCallResource(try OpenAI.CustomToolCallResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("computer_call") { return .computerToolCall(try OpenAI.ComputerToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("computer_call_output") { return .computerToolCallOutputResource(try OpenAI.ComputerToolCallOutputResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("tool_search_call") { return .toolSearchCall(try OpenAI.ToolSearchCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("tool_search_output") { return .toolSearchOutput(try OpenAI.ToolSearchOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("program") { return .program(try OpenAI.Program.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("program_output") { return .programOutput(try OpenAI.ProgramOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("shell_call") { return .functionShellCall(try OpenAI.FunctionShellCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("shell_call_output") { return .functionShellCallOutput(try OpenAI.FunctionShellCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("apply_patch_call") { return .applyPatchToolCall(try OpenAI.ApplyPatchToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_approval_request") { return .mCPApprovalRequest(try OpenAI.MCPApprovalRequest.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_approval_response") { return .mCPApprovalResponseResource(try OpenAI.MCPApprovalResponseResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_call") { return .mCPToolCall(try OpenAI.MCPToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_tool_call_output") { return .customToolCallOutputResource(try OpenAI.CustomToolCallOutputResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("video_metadata_call_output") { return .videoMetadataCallOutput(try OpenAI.VideoMetadataCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("video_read_call_output") { return .videoReadCallOutput(try OpenAI.VideoReadCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("message") { return .inputMessageResource(try OpenAI.InputMessageResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("file_search_call") { return .fileSearchToolCall(try OpenAI.FileSearchToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function_call_output") { return .functionToolCallOutputResource(try OpenAI.FunctionToolCallOutputResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("additional_tools") { return .additionalTools(try OpenAI.AdditionalTools.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("reasoning_deadline") { return .reasoningDeadline(try OpenAI.ReasoningDeadline.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("clock_call_output") { return .clockCallOutput(try OpenAI.ClockCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("code_interpreter_call") { return .codeInterpreterToolCall(try OpenAI.CodeInterpreterToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("apply_patch_call_output") { return .applyPatchToolCallOutput(try OpenAI.ApplyPatchToolCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_list_tools") { return .mCPListTools(try OpenAI.MCPListTools.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("video_metadata_call") { return .videoMetadataCall(try OpenAI.VideoMetadataCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("video_read_call") { return .videoReadCall(try OpenAI.VideoReadCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("web_search_call") { return .webSearchToolCall(try OpenAI.WebSearchToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("reasoning") { return .reasoningItem(try OpenAI.ReasoningItem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("current_time_reminder") { return .currentTimeReminder(try OpenAI.CurrentTimeReminder.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("clock_call") { return .clockCall(try OpenAI.ClockCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("compaction") { return .compactionBody(try OpenAI.CompactionBody.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("image_generation_call") { return .imageGenToolCall(try OpenAI.ImageGenToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("configuration_update") { return .responseConfigurationUpdate(try OpenAI.ResponseConfigurationUpdate.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inputMessageResource(let value): try OpenAI.InputMessageResource.coder.json(value)
                    case .outputMessage(let value): try OpenAI.OutputMessage.coder.json(value)
                    case .fileSearchToolCall(let value): try OpenAI.FileSearchToolCall.coder.json(value)
                    case .computerToolCall(let value): try OpenAI.ComputerToolCall.coder.json(value)
                    case .computerToolCallOutputResource(let value): try OpenAI.ComputerToolCallOutputResource.coder.json(value)
                    case .webSearchToolCall(let value): try OpenAI.WebSearchToolCall.coder.json(value)
                    case .functionToolCallResource(let value): try OpenAI.FunctionToolCallResource.coder.json(value)
                    case .functionToolCallOutputResource(let value): try OpenAI.FunctionToolCallOutputResource.coder.json(value)
                    case .toolSearchCall(let value): try OpenAI.ToolSearchCall.coder.json(value)
                    case .toolSearchOutput(let value): try OpenAI.ToolSearchOutput.coder.json(value)
                    case .additionalTools(let value): try OpenAI.AdditionalTools.coder.json(value)
                    case .responseConfigurationUpdate(let value): try OpenAI.ResponseConfigurationUpdate.coder.json(value)
                    case .reasoningItem(let value): try OpenAI.ReasoningItem.coder.json(value)
                    case .reasoningDeadline(let value): try OpenAI.ReasoningDeadline.coder.json(value)
                    case .currentTimeReminder(let value): try OpenAI.CurrentTimeReminder.coder.json(value)
                    case .clockCall(let value): try OpenAI.ClockCall.coder.json(value)
                    case .clockCallOutput(let value): try OpenAI.ClockCallOutput.coder.json(value)
                    case .program(let value): try OpenAI.Program.coder.json(value)
                    case .programOutput(let value): try OpenAI.ProgramOutput.coder.json(value)
                    case .compactionBody(let value): try OpenAI.CompactionBody.coder.json(value)
                    case .imageGenToolCall(let value): try OpenAI.ImageGenToolCall.coder.json(value)
                    case .codeInterpreterToolCall(let value): try OpenAI.CodeInterpreterToolCall.coder.json(value)
                    case .functionShellCall(let value): try OpenAI.FunctionShellCall.coder.json(value)
                    case .functionShellCallOutput(let value): try OpenAI.FunctionShellCallOutput.coder.json(value)
                    case .applyPatchToolCall(let value): try OpenAI.ApplyPatchToolCall.coder.json(value)
                    case .applyPatchToolCallOutput(let value): try OpenAI.ApplyPatchToolCallOutput.coder.json(value)
                    case .mCPListTools(let value): try OpenAI.MCPListTools.coder.json(value)
                    case .mCPApprovalRequest(let value): try OpenAI.MCPApprovalRequest.coder.json(value)
                    case .mCPApprovalResponseResource(let value): try OpenAI.MCPApprovalResponseResource.coder.json(value)
                    case .mCPToolCall(let value): try OpenAI.MCPToolCall.coder.json(value)
                    case .customToolCallResource(let value): try OpenAI.CustomToolCallResource.coder.json(value)
                    case .customToolCallOutputResource(let value): try OpenAI.CustomToolCallOutputResource.coder.json(value)
                    case .videoMetadataCall(let value): try OpenAI.VideoMetadataCall.coder.json(value)
                    case .videoReadCall(let value): try OpenAI.VideoReadCall.coder.json(value)
                    case .videoMetadataCallOutput(let value): try OpenAI.VideoMetadataCallOutput.coder.json(value)
                    case .videoReadCallOutput(let value): try OpenAI.VideoReadCallOutput.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
