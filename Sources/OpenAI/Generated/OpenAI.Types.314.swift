public import JSON
public import JSON_Macros

extension OpenAI {
    public enum CreateSessionItemParam: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.SessionMessageParam)
        indirect case sessionFunctionParamFunctionCall(OpenAI.SessionFunctionParamFunctionCall)
        indirect case sessionFunctionParamFunctionCallOutput(OpenAI.SessionFunctionParamFunctionCallOutput)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function_call") { return .sessionFunctionParamFunctionCall(try OpenAI.SessionFunctionParamFunctionCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function_call_output") {
                        return .sessionFunctionParamFunctionCallOutput(try OpenAI.SessionFunctionParamFunctionCallOutput.coder.parse(json: json))
                    }
                    if true { return .any(try OpenAI.SessionMessageParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.SessionMessageParam.coder.json(value)
                    case .sessionFunctionParamFunctionCall(let value): try OpenAI.SessionFunctionParamFunctionCall.coder.json(value)
                    case .sessionFunctionParamFunctionCallOutput(let value): try OpenAI.SessionFunctionParamFunctionCallOutput.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionOutcomeResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var model: String
        public var input: OpenAI.OutcomeInputResource
        public var maxIterations: Int64
        public var remainingIterations: Int64

        public init(id: String, model: String, input: OpenAI.OutcomeInputResource, maxIterations: Int64, remainingIterations: Int64) {
            self.id = id
            self.model = model
            self.input = input
            self.maxIterations = maxIterations
            self.remainingIterations = remainingIterations
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessProgramsResource: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.AccessProgramsResource.Cyber

        public init(cyber: OpenAI.AccessProgramsResource.Cyber) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.AccessProgramsResource {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standard
        case daybreakBlue
        case daybreakRed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standard": .standard
                case "daybreak_blue": .daybreakBlue
                case "daybreak_red": .daybreakRed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standard: "standard"
            case .daybreakBlue: "daybreak_blue"
            case .daybreakRed: "daybreak_red"
            case .other(let value): value
            }
        }
    }
}
