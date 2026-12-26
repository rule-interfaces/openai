public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionCallOutputItemParam.TypeValue
        public var output: OpenAI.BetaFunctionCallOutputItemParam.Output
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var status: OpenAI.BetaFunctionCallOutputItemParam.Status?

        public init(
            output: OpenAI.BetaFunctionCallOutputItemParam.Output,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            status: OpenAI.BetaFunctionCallOutputItemParam.Status? = nil
        ) {
            self.output = output
            self.agent = agent
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            type: OpenAI.BetaFunctionCallOutputItemParam.TypeValue,
            output: OpenAI.BetaFunctionCallOutputItemParam.Output,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            callId: String?,
            name: String?,
            namespace: String?,
            caller: OpenAI.BetaToolCallCallerParam?,
            status: OpenAI.BetaFunctionCallOutputItemParam.Status?
        ) {
            self.type = type
            self.output = output
            self.agent = agent
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
        }
    }
}

extension OpenAI.BetaFunctionCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionCallOutputItemParam.Output.List {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContentParam(try OpenAI.BetaInputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContentParamAutoParam(try OpenAI.BetaInputImageContentParamAutoParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContentParam(try OpenAI.BetaInputFileContentParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaInputTextContentParam(let value): try OpenAI.BetaInputTextContentParam.coder.json(value)
                case .betaInputImageContentParamAutoParam(let value): try OpenAI.BetaInputImageContentParamAutoParam.coder.json(value)
                case .betaInputFileContentParam(let value): try OpenAI.BetaInputFileContentParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaFunctionCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.BetaFunctionCallOutputItemParam.Output.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.BetaFunctionCallOutputItemParam.Output.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaFunctionCallOutputItemParam.Output {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContentParam(OpenAI.BetaInputTextContentParam)
        indirect case betaInputImageContentParamAutoParam(OpenAI.BetaInputImageContentParamAutoParam)
        indirect case betaInputFileContentParam(OpenAI.BetaInputFileContentParam)
        case other(JSON)
    }
}

extension OpenAI.BetaFunctionCallOutputItemParam.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaFunctionCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension OpenAI.BetaFunctionCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.BetaFunctionCallOutputItemParam.Output.List])
        case other(JSON)
    }
}

extension OpenAI.BetaFunctionCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
