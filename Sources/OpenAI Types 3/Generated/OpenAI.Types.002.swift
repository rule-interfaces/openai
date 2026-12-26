public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaToolChoiceParam: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.BetaToolChoiceParam.Choice)
        indirect case betaToolChoiceAllowed(OpenAI.BetaToolChoiceAllowed)
        indirect case betaToolChoiceTypes(OpenAI.BetaToolChoiceTypes)
        indirect case betaToolChoiceFunction(OpenAI.BetaToolChoiceFunction)
        indirect case betaToolChoiceMcp(OpenAI.BetaToolChoiceMCP)
        indirect case betaToolChoiceCustom(OpenAI.BetaToolChoiceCustom)
        indirect case betaSpecificProgrammaticToolCallingParam(OpenAI.BetaSpecificProgrammaticToolCallingParam)
        indirect case betaSpecificApplyPatchParam(OpenAI.BetaSpecificApplyPatchParam)
        indirect case betaSpecificFunctionShellParam(OpenAI.BetaSpecificFunctionShellParam)
        case other(JSON)
    }
}

extension OpenAI.BetaToolChoiceParam.Choice {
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

extension OpenAI.BetaToolChoiceParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowed_tools") { return .betaToolChoiceAllowed(try OpenAI.BetaToolChoiceAllowed.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .betaToolChoiceFunction(try OpenAI.BetaToolChoiceFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .betaToolChoiceMcp(try OpenAI.BetaToolChoiceMCP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .betaToolChoiceCustom(try OpenAI.BetaToolChoiceCustom.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("programmatic_tool_calling") {
                    return .betaSpecificProgrammaticToolCallingParam(try OpenAI.BetaSpecificProgrammaticToolCallingParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch") { return .betaSpecificApplyPatchParam(try OpenAI.BetaSpecificApplyPatchParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell") { return .betaSpecificFunctionShellParam(try OpenAI.BetaSpecificFunctionShellParam.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["type"]) { return .betaToolChoiceTypes(try OpenAI.BetaToolChoiceTypes.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) { return .choice(try OpenAI.BetaToolChoiceParam.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenAI.BetaToolChoiceParam.Choice.coder.json(value)
                case .betaToolChoiceAllowed(let value): try OpenAI.BetaToolChoiceAllowed.coder.json(value)
                case .betaToolChoiceTypes(let value): try OpenAI.BetaToolChoiceTypes.coder.json(value)
                case .betaToolChoiceFunction(let value): try OpenAI.BetaToolChoiceFunction.coder.json(value)
                case .betaToolChoiceMcp(let value): try OpenAI.BetaToolChoiceMCP.coder.json(value)
                case .betaToolChoiceCustom(let value): try OpenAI.BetaToolChoiceCustom.coder.json(value)
                case .betaSpecificProgrammaticToolCallingParam(let value): try OpenAI.BetaSpecificProgrammaticToolCallingParam.coder.json(value)
                case .betaSpecificApplyPatchParam(let value): try OpenAI.BetaSpecificApplyPatchParam.coder.json(value)
                case .betaSpecificFunctionShellParam(let value): try OpenAI.BetaSpecificFunctionShellParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaToolChoiceParam {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}
