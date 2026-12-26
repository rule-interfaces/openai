public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveResponsesDelegationSettingsUpdateInputParam: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var instructions: String?
        public var maxOutputTokens: Int64?
        public var serviceTier: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ServiceTier?
        public var reasoning: OpenAI.LiveDelegationReasoningInputParam?
        public var text: OpenAI.LiveDelegationTextInputParam?
        public var tools: [OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.Tools]?
        public var toolChoice: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice?
        public var parallelToolCalls: Bool?

        public init(
            model: String? = nil,
            instructions: String? = nil,
            maxOutputTokens: Int64? = nil,
            serviceTier: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ServiceTier? = nil,
            reasoning: OpenAI.LiveDelegationReasoningInputParam? = nil,
            text: OpenAI.LiveDelegationTextInputParam? = nil,
            tools: [OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.Tools]? = nil,
            toolChoice: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil
        ) {
            self.model = model
            self.instructions = instructions
            self.maxOutputTokens = maxOutputTokens
            self.serviceTier = serviceTier
            self.reasoning = reasoning
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
        }
    }
}

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            case "fast_tier_temp_pilot": .fastTierTempPilot
            case "flex": .flex
            case "priority": .priority
            case "ultrafast": .ultrafast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .fastTierTempPilot: "fast_tier_temp_pilot"
        case .flex: "flex"
        case .priority: "priority"
        case .ultrafast: "ultrafast"
        case .other(let value): value
        }
    }
}

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .liveFunctionToolInputParam(try OpenAI.LiveFunctionToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search") { return .liveWebSearchToolInputParam(try OpenAI.LiveWebSearchToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .liveFileSearchToolInputParam(try OpenAI.LiveFileSearchToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .liveCodeInterpreterToolInputParam(try OpenAI.LiveCodeInterpreterToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell") { return .liveHostedShellToolInputParam(try OpenAI.LiveHostedShellToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation") { return .liveImageGenerationToolInputParam(try OpenAI.LiveImageGenerationToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .liveMcpToolInputParam(try OpenAI.LiveMCPToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .liveCustomToolInputParam(try OpenAI.LiveCustomToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("namespace") { return .liveNamespaceToolInputParam(try OpenAI.LiveNamespaceToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search") { return .liveToolSearchToolInputParam(try OpenAI.LiveToolSearchToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("programmatic_tool_calling") { return .liveProgrammaticToolInputParam(try OpenAI.LiveProgrammaticToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer") { return .liveComputerToolInputParam(try OpenAI.LiveComputerToolInputParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch") { return .liveApplyPatchToolInputParam(try OpenAI.LiveApplyPatchToolInputParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveFunctionToolInputParam(let value): try OpenAI.LiveFunctionToolInputParam.coder.json(value)
                case .liveWebSearchToolInputParam(let value): try OpenAI.LiveWebSearchToolInputParam.coder.json(value)
                case .liveFileSearchToolInputParam(let value): try OpenAI.LiveFileSearchToolInputParam.coder.json(value)
                case .liveCodeInterpreterToolInputParam(let value): try OpenAI.LiveCodeInterpreterToolInputParam.coder.json(value)
                case .liveHostedShellToolInputParam(let value): try OpenAI.LiveHostedShellToolInputParam.coder.json(value)
                case .liveImageGenerationToolInputParam(let value): try OpenAI.LiveImageGenerationToolInputParam.coder.json(value)
                case .liveMcpToolInputParam(let value): try OpenAI.LiveMCPToolInputParam.coder.json(value)
                case .liveCustomToolInputParam(let value): try OpenAI.LiveCustomToolInputParam.coder.json(value)
                case .liveNamespaceToolInputParam(let value): try OpenAI.LiveNamespaceToolInputParam.coder.json(value)
                case .liveToolSearchToolInputParam(let value): try OpenAI.LiveToolSearchToolInputParam.coder.json(value)
                case .liveProgrammaticToolInputParam(let value): try OpenAI.LiveProgrammaticToolInputParam.coder.json(value)
                case .liveComputerToolInputParam(let value): try OpenAI.LiveComputerToolInputParam.coder.json(value)
                case .liveApplyPatchToolInputParam(let value): try OpenAI.LiveApplyPatchToolInputParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "none": .none
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .none: "none"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice.AnyValue {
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

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowed_tools") { return .liveAllowedToolsChoiceParam(try OpenAI.LiveAllowedToolsChoiceParam.coder.parse(json: json)) }
                if json.isString && [.string("auto"), .string("none"), .string("required")].contains(json) {
                    return .choice(try OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice.Choice.coder.parse(json: json))
                }
                if true { return .any(try OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice.AnyValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice.Choice.coder.json(value)
                case .any(let value): try OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice.AnyValue.coder.json(value)
                case .liveAllowedToolsChoiceParam(let value): try OpenAI.LiveAllowedToolsChoiceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case none
        case required
        case other(String)
    }
}

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice {
    public enum AnyValue: Hashable, Sendable, JSON.Coded {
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

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case fastTierTempPilot
        case flex
        case priority
        case ultrafast
        case other(String)
    }
}

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case liveFunctionToolInputParam(OpenAI.LiveFunctionToolInputParam)
        indirect case liveWebSearchToolInputParam(OpenAI.LiveWebSearchToolInputParam)
        indirect case liveFileSearchToolInputParam(OpenAI.LiveFileSearchToolInputParam)
        indirect case liveCodeInterpreterToolInputParam(OpenAI.LiveCodeInterpreterToolInputParam)
        indirect case liveHostedShellToolInputParam(OpenAI.LiveHostedShellToolInputParam)
        indirect case liveImageGenerationToolInputParam(OpenAI.LiveImageGenerationToolInputParam)
        indirect case liveMcpToolInputParam(OpenAI.LiveMCPToolInputParam)
        indirect case liveCustomToolInputParam(OpenAI.LiveCustomToolInputParam)
        indirect case liveNamespaceToolInputParam(OpenAI.LiveNamespaceToolInputParam)
        indirect case liveToolSearchToolInputParam(OpenAI.LiveToolSearchToolInputParam)
        indirect case liveProgrammaticToolInputParam(OpenAI.LiveProgrammaticToolInputParam)
        indirect case liveComputerToolInputParam(OpenAI.LiveComputerToolInputParam)
        indirect case liveApplyPatchToolInputParam(OpenAI.LiveApplyPatchToolInputParam)
        case other(JSON)
    }
}

extension OpenAI.LiveResponsesDelegationSettingsUpdateInputParam {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice.Choice)
        indirect case any(OpenAI.LiveResponsesDelegationSettingsUpdateInputParam.ToolChoice.AnyValue)
        indirect case liveAllowedToolsChoiceParam(OpenAI.LiveAllowedToolsChoiceParam)
        case other(JSON)
    }
}
