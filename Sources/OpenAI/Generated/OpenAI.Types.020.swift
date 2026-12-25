public import JSON

extension OpenAI {
    public enum ToolChoiceParam: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.ToolChoiceParam.Choice)
        indirect case toolChoiceAllowed(OpenAI.ToolChoiceAllowed)
        indirect case toolChoiceTypes(OpenAI.ToolChoiceTypes)
        indirect case toolChoiceFunction(OpenAI.ToolChoiceFunction)
        indirect case toolChoiceMCP(OpenAI.ToolChoiceMCP)
        indirect case toolChoiceCustom(OpenAI.ToolChoiceCustom)
        indirect case specificProgrammaticToolCallingParam(OpenAI.SpecificProgrammaticToolCallingParam)
        indirect case specificApplyPatchParam(OpenAI.SpecificApplyPatchParam)
        indirect case specificFunctionShellParam(OpenAI.SpecificFunctionShellParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("allowed_tools") { return .toolChoiceAllowed(try OpenAI.ToolChoiceAllowed.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function") { return .toolChoiceFunction(try OpenAI.ToolChoiceFunction.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp") { return .toolChoiceMCP(try OpenAI.ToolChoiceMCP.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .toolChoiceCustom(try OpenAI.ToolChoiceCustom.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("programmatic_tool_calling") {
                        return .specificProgrammaticToolCallingParam(try OpenAI.SpecificProgrammaticToolCallingParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("apply_patch") { return .specificApplyPatchParam(try OpenAI.SpecificApplyPatchParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("shell") { return .specificFunctionShellParam(try OpenAI.SpecificFunctionShellParam.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["type"]) { return .toolChoiceTypes(try OpenAI.ToolChoiceTypes.coder.parse(json: json)) }
                    if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) { return .choice(try OpenAI.ToolChoiceParam.Choice.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.ToolChoiceParam.Choice.coder.json(value)
                    case .toolChoiceAllowed(let value): try OpenAI.ToolChoiceAllowed.coder.json(value)
                    case .toolChoiceTypes(let value): try OpenAI.ToolChoiceTypes.coder.json(value)
                    case .toolChoiceFunction(let value): try OpenAI.ToolChoiceFunction.coder.json(value)
                    case .toolChoiceMCP(let value): try OpenAI.ToolChoiceMCP.coder.json(value)
                    case .toolChoiceCustom(let value): try OpenAI.ToolChoiceCustom.coder.json(value)
                    case .specificProgrammaticToolCallingParam(let value): try OpenAI.SpecificProgrammaticToolCallingParam.coder.json(value)
                    case .specificApplyPatchParam(let value): try OpenAI.SpecificApplyPatchParam.coder.json(value)
                    case .specificFunctionShellParam(let value): try OpenAI.SpecificFunctionShellParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ToolChoiceParam {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case auto
        case required
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "auto": .auto
                case "required": .required
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .auto: "auto"
            case .required: "required"
            case .other(let value): value
            }
        }
    }
}
