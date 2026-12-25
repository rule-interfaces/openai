public import JSON

extension OpenAI {
    public enum BetaConfigurationToolDefinition: Hashable, Sendable, JSON.Coded {
        indirect case betaFunctionToolParam(OpenAI.BetaFunctionToolParam)
        indirect case betaFileSearchTool(OpenAI.BetaFileSearchTool)
        indirect case betaComputerTool(OpenAI.BetaComputerTool)
        indirect case betaComputerUsePreviewTool(OpenAI.BetaComputerUsePreviewTool)
        indirect case betaWebSearchTool(OpenAI.BetaWebSearchTool)
        indirect case betaMCPTool(OpenAI.BetaMCPTool)
        indirect case betaCodeInterpreterTool(OpenAI.BetaCodeInterpreterTool)
        indirect case betaClockToolParam(OpenAI.BetaClockToolParam)
        indirect case betaProgrammaticToolCallingParam(OpenAI.BetaProgrammaticToolCallingParam)
        indirect case betaImageGenTool(OpenAI.BetaImageGenTool)
        indirect case betaFunctionShellToolParam(OpenAI.BetaFunctionShellToolParam)
        indirect case betaCustomToolParam(OpenAI.BetaCustomToolParam)
        indirect case betaNamespaceToolParam(OpenAI.BetaNamespaceToolParam)
        indirect case betaToolSearchToolParam(OpenAI.BetaToolSearchToolParam)
        indirect case betaWebSearchPreviewTool(OpenAI.BetaWebSearchPreviewTool)
        indirect case betaApplyPatchToolParam(OpenAI.BetaApplyPatchToolParam)
        indirect case betaResponseVideoReadTool(OpenAI.BetaResponseVideoReadTool)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("computer_use_preview") { return .betaComputerUsePreviewTool(try OpenAI.BetaComputerUsePreviewTool.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("namespace") { return .betaNamespaceToolParam(try OpenAI.BetaNamespaceToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function") { return .betaFunctionToolParam(try OpenAI.BetaFunctionToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("file_search") { return .betaFileSearchTool(try OpenAI.BetaFileSearchTool.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp") { return .betaMCPTool(try OpenAI.BetaMCPTool.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("code_interpreter") { return .betaCodeInterpreterTool(try OpenAI.BetaCodeInterpreterTool.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .betaCustomToolParam(try OpenAI.BetaCustomToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("video_read") { return .betaResponseVideoReadTool(try OpenAI.BetaResponseVideoReadTool.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("computer") { return .betaComputerTool(try OpenAI.BetaComputerTool.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("clock") { return .betaClockToolParam(try OpenAI.BetaClockToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("programmatic_tool_calling") {
                        return .betaProgrammaticToolCallingParam(try OpenAI.BetaProgrammaticToolCallingParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("image_generation") { return .betaImageGenTool(try OpenAI.BetaImageGenTool.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("shell") { return .betaFunctionShellToolParam(try OpenAI.BetaFunctionShellToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("tool_search") { return .betaToolSearchToolParam(try OpenAI.BetaToolSearchToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("apply_patch") { return .betaApplyPatchToolParam(try OpenAI.BetaApplyPatchToolParam.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["type"]) {
                        do throws(JSON.Error) { return .betaWebSearchTool(try OpenAI.BetaWebSearchTool.coder.parse(json: json)) } catch {}
                    }
                    if json.isObject && OpenAI.has(json, ["type"]) { return .betaWebSearchPreviewTool(try OpenAI.BetaWebSearchPreviewTool.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaFunctionToolParam(let value): try OpenAI.BetaFunctionToolParam.coder.json(value)
                    case .betaFileSearchTool(let value): try OpenAI.BetaFileSearchTool.coder.json(value)
                    case .betaComputerTool(let value): try OpenAI.BetaComputerTool.coder.json(value)
                    case .betaComputerUsePreviewTool(let value): try OpenAI.BetaComputerUsePreviewTool.coder.json(value)
                    case .betaWebSearchTool(let value): try OpenAI.BetaWebSearchTool.coder.json(value)
                    case .betaMCPTool(let value): try OpenAI.BetaMCPTool.coder.json(value)
                    case .betaCodeInterpreterTool(let value): try OpenAI.BetaCodeInterpreterTool.coder.json(value)
                    case .betaClockToolParam(let value): try OpenAI.BetaClockToolParam.coder.json(value)
                    case .betaProgrammaticToolCallingParam(let value): try OpenAI.BetaProgrammaticToolCallingParam.coder.json(value)
                    case .betaImageGenTool(let value): try OpenAI.BetaImageGenTool.coder.json(value)
                    case .betaFunctionShellToolParam(let value): try OpenAI.BetaFunctionShellToolParam.coder.json(value)
                    case .betaCustomToolParam(let value): try OpenAI.BetaCustomToolParam.coder.json(value)
                    case .betaNamespaceToolParam(let value): try OpenAI.BetaNamespaceToolParam.coder.json(value)
                    case .betaToolSearchToolParam(let value): try OpenAI.BetaToolSearchToolParam.coder.json(value)
                    case .betaWebSearchPreviewTool(let value): try OpenAI.BetaWebSearchPreviewTool.coder.json(value)
                    case .betaApplyPatchToolParam(let value): try OpenAI.BetaApplyPatchToolParam.coder.json(value)
                    case .betaResponseVideoReadTool(let value): try OpenAI.BetaResponseVideoReadTool.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
