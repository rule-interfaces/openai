public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveAllowedToolsChoiceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveAllowedToolsChoiceParam.TypeValue
        public var tools: [OpenAI.LiveAllowedToolsChoiceParam.Tools]
        public var mode: OpenAI.LiveAllowedToolsChoiceParam.Mode?

        public init(tools: [OpenAI.LiveAllowedToolsChoiceParam.Tools], mode: OpenAI.LiveAllowedToolsChoiceParam.Mode? = nil) {
            self.tools = tools
            self.mode = mode
            self.type = .allowedTools
        }

        private init(type: OpenAI.LiveAllowedToolsChoiceParam.TypeValue, tools: [OpenAI.LiveAllowedToolsChoiceParam.Tools], mode: OpenAI.LiveAllowedToolsChoiceParam.Mode?) {
            self.type = type
            self.tools = tools
            self.mode = mode
        }
    }
}

extension OpenAI.LiveAllowedToolsChoiceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveAllowedToolsChoiceParam.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .liveFunctionToolChoiceParam(try OpenAI.LiveFunctionToolChoiceParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .liveMcpToolChoiceParam(try OpenAI.LiveMCPToolChoiceParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .liveSpecificCustomToolParam(try OpenAI.LiveSpecificCustomToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .liveSpecificFileSearchParam(try OpenAI.LiveSpecificFileSearchParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search") { return .liveSpecificWebSearchParam(try OpenAI.LiveSpecificWebSearchParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_preview") { return .liveSpecificWebSearchPreviewParam(try OpenAI.LiveSpecificWebSearchPreviewParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation") { return .liveSpecificImageGenParam(try OpenAI.LiveSpecificImageGenParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer") { return .liveSpecificComputerParam(try OpenAI.LiveSpecificComputerParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .liveSpecificCodeInterpreterParam(try OpenAI.LiveSpecificCodeInterpreterParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("programmatic_tool_calling") {
                    return .liveSpecificProgrammaticToolCallingParam(try OpenAI.LiveSpecificProgrammaticToolCallingParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("shell") { return .liveSpecificFunctionShellParam(try OpenAI.LiveSpecificFunctionShellParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch") { return .liveSpecificApplyPatchParam(try OpenAI.LiveSpecificApplyPatchParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveFunctionToolChoiceParam(let value): try OpenAI.LiveFunctionToolChoiceParam.coder.json(value)
                case .liveMcpToolChoiceParam(let value): try OpenAI.LiveMCPToolChoiceParam.coder.json(value)
                case .liveSpecificFileSearchParam(let value): try OpenAI.LiveSpecificFileSearchParam.coder.json(value)
                case .liveSpecificWebSearchParam(let value): try OpenAI.LiveSpecificWebSearchParam.coder.json(value)
                case .liveSpecificWebSearchPreviewParam(let value): try OpenAI.LiveSpecificWebSearchPreviewParam.coder.json(value)
                case .liveSpecificImageGenParam(let value): try OpenAI.LiveSpecificImageGenParam.coder.json(value)
                case .liveSpecificComputerParam(let value): try OpenAI.LiveSpecificComputerParam.coder.json(value)
                case .liveSpecificCodeInterpreterParam(let value): try OpenAI.LiveSpecificCodeInterpreterParam.coder.json(value)
                case .liveSpecificProgrammaticToolCallingParam(let value): try OpenAI.LiveSpecificProgrammaticToolCallingParam.coder.json(value)
                case .liveSpecificFunctionShellParam(let value): try OpenAI.LiveSpecificFunctionShellParam.coder.json(value)
                case .liveSpecificCustomToolParam(let value): try OpenAI.LiveSpecificCustomToolParam.coder.json(value)
                case .liveSpecificApplyPatchParam(let value): try OpenAI.LiveSpecificApplyPatchParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveAllowedToolsChoiceParam.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension OpenAI.LiveAllowedToolsChoiceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowedTools = "allowed_tools"
    }
}

extension OpenAI.LiveAllowedToolsChoiceParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case liveFunctionToolChoiceParam(OpenAI.LiveFunctionToolChoiceParam)
        indirect case liveMcpToolChoiceParam(OpenAI.LiveMCPToolChoiceParam)
        indirect case liveSpecificFileSearchParam(OpenAI.LiveSpecificFileSearchParam)
        indirect case liveSpecificWebSearchParam(OpenAI.LiveSpecificWebSearchParam)
        indirect case liveSpecificWebSearchPreviewParam(OpenAI.LiveSpecificWebSearchPreviewParam)
        indirect case liveSpecificImageGenParam(OpenAI.LiveSpecificImageGenParam)
        indirect case liveSpecificComputerParam(OpenAI.LiveSpecificComputerParam)
        indirect case liveSpecificCodeInterpreterParam(OpenAI.LiveSpecificCodeInterpreterParam)
        indirect case liveSpecificProgrammaticToolCallingParam(OpenAI.LiveSpecificProgrammaticToolCallingParam)
        indirect case liveSpecificFunctionShellParam(OpenAI.LiveSpecificFunctionShellParam)
        indirect case liveSpecificCustomToolParam(OpenAI.LiveSpecificCustomToolParam)
        indirect case liveSpecificApplyPatchParam(OpenAI.LiveSpecificApplyPatchParam)
        case other(JSON)
    }
}

extension OpenAI.LiveAllowedToolsChoiceParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}
