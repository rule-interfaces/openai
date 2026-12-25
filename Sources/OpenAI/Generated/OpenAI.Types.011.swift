public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponsesCustomToolCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var output: [OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var status: OpenAI.BetaResponsesCustomToolCallOutputItemParam.Status?

        public init(
            callId: String,
            type: String,
            output: [OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output],
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            status: OpenAI.BetaResponsesCustomToolCallOutputItemParam.Status? = nil
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
            self.status = status
        }
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContentParam(OpenAI.BetaInputTextContentParam)
        indirect case betaInputImageContentParamAutoParam(OpenAI.BetaInputImageContentParamAutoParam)
        indirect case betaInputFileContentParam(OpenAI.BetaInputFileContentParam)
        indirect case object(OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.Object)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContentParam(try OpenAI.BetaInputTextContentParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContentParamAutoParam(try OpenAI.BetaInputImageContentParamAutoParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContentParam(try OpenAI.BetaInputFileContentParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_audio") { return .object(try OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaInputTextContentParam(let value): try OpenAI.BetaInputTextContentParam.coder.json(value)
                    case .betaInputImageContentParamAutoParam(let value): try OpenAI.BetaInputImageContentParamAutoParam.coder.json(value)
                    case .betaInputFileContentParam(let value): try OpenAI.BetaInputFileContentParam.coder.json(value)
                    case .object(let value): try OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}
