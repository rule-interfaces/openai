public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreationAllowance: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool

        public init(allowed: Bool) {
            self.allowed = allowed
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var codeInterpreter: OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter

        public init(id: String, type: String, codeInterpreter: OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter) {
            self.id = id
            self.type = type
            self.codeInterpreter = codeInterpreter
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case runStepDetailsToolCallsCodeOutputLogsObject(OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject)
        indirect case runStepDetailsToolCallsCodeOutputImageObject(OpenAI.RunStepDetailsToolCallsCodeOutputImageObject)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("logs") {
                        return .runStepDetailsToolCallsCodeOutputLogsObject(try OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("image") {
                        return .runStepDetailsToolCallsCodeOutputImageObject(try OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .runStepDetailsToolCallsCodeOutputLogsObject(let value): try OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.coder.json(value)
                    case .runStepDetailsToolCallsCodeOutputImageObject(let value): try OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsCodeObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var input: String
        public var outputs: [OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter.Outputs]

        public init(input: String, outputs: [OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter.Outputs]) {
            self.input = input
            self.outputs = outputs
        }
    }
}
