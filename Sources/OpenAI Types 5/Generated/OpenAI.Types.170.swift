public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    public enum ConfigurationToolDefinition: Hashable, Sendable, JSON.Coded {
        indirect case functionToolParam(OpenAI.FunctionToolParam)
        indirect case fileSearchTool(OpenAI.FileSearchTool)
        indirect case computerTool(OpenAI.ComputerTool)
        indirect case computerUsePreviewTool(OpenAI.ComputerUsePreviewTool)
        indirect case webSearchTool(OpenAI.WebSearchTool)
        indirect case mcpTool(OpenAI.MCPTool)
        indirect case codeInterpreterTool(OpenAI.CodeInterpreterTool)
        indirect case clockToolParam(OpenAI.ClockToolParam)
        indirect case programmaticToolCallingParam(OpenAI.ProgrammaticToolCallingParam)
        indirect case imageGenTool(OpenAI.ImageGenTool)
        indirect case functionShellToolParam(OpenAI.FunctionShellToolParam)
        indirect case customToolParam(OpenAI.CustomToolParam)
        indirect case namespaceToolParam(OpenAI.NamespaceToolParam)
        indirect case toolSearchToolParam(OpenAI.ToolSearchToolParam)
        indirect case webSearchPreviewTool(OpenAI.WebSearchPreviewTool)
        indirect case applyPatchToolParam(OpenAI.ApplyPatchToolParam)
        indirect case responseVideoReadTool(OpenAI.ResponseVideoReadTool)
        case other(JSON)
    }
}

extension OpenAI.ConfigurationToolDefinition {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("computer_use_preview") { return .computerUsePreviewTool(try OpenAI.ComputerUsePreviewTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("namespace") { return .namespaceToolParam(try OpenAI.NamespaceToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .functionToolParam(try OpenAI.FunctionToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .fileSearchTool(try OpenAI.FileSearchTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .mcpTool(try OpenAI.MCPTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .codeInterpreterTool(try OpenAI.CodeInterpreterTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customToolParam(try OpenAI.CustomToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video_read") { return .responseVideoReadTool(try OpenAI.ResponseVideoReadTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer") { return .computerTool(try OpenAI.ComputerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock") { return .clockToolParam(try OpenAI.ClockToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("programmatic_tool_calling") { return .programmaticToolCallingParam(try OpenAI.ProgrammaticToolCallingParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation") { return .imageGenTool(try OpenAI.ImageGenTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell") { return .functionShellToolParam(try OpenAI.FunctionShellToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search") { return .toolSearchToolParam(try OpenAI.ToolSearchToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch") { return .applyPatchToolParam(try OpenAI.ApplyPatchToolParam.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .webSearchTool(try OpenAI.WebSearchTool.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenAI.has(json, ["type"]) { return .webSearchPreviewTool(try OpenAI.WebSearchPreviewTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .functionToolParam(let value): try OpenAI.FunctionToolParam.coder.json(value)
                case .fileSearchTool(let value): try OpenAI.FileSearchTool.coder.json(value)
                case .computerTool(let value): try OpenAI.ComputerTool.coder.json(value)
                case .computerUsePreviewTool(let value): try OpenAI.ComputerUsePreviewTool.coder.json(value)
                case .webSearchTool(let value): try OpenAI.WebSearchTool.coder.json(value)
                case .mcpTool(let value): try OpenAI.MCPTool.coder.json(value)
                case .codeInterpreterTool(let value): try OpenAI.CodeInterpreterTool.coder.json(value)
                case .clockToolParam(let value): try OpenAI.ClockToolParam.coder.json(value)
                case .programmaticToolCallingParam(let value): try OpenAI.ProgrammaticToolCallingParam.coder.json(value)
                case .imageGenTool(let value): try OpenAI.ImageGenTool.coder.json(value)
                case .functionShellToolParam(let value): try OpenAI.FunctionShellToolParam.coder.json(value)
                case .customToolParam(let value): try OpenAI.CustomToolParam.coder.json(value)
                case .namespaceToolParam(let value): try OpenAI.NamespaceToolParam.coder.json(value)
                case .toolSearchToolParam(let value): try OpenAI.ToolSearchToolParam.coder.json(value)
                case .webSearchPreviewTool(let value): try OpenAI.WebSearchPreviewTool.coder.json(value)
                case .applyPatchToolParam(let value): try OpenAI.ApplyPatchToolParam.coder.json(value)
                case .responseVideoReadTool(let value): try OpenAI.ResponseVideoReadTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
