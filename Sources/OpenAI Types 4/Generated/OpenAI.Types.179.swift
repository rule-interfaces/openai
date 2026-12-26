public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.RunStepDetailsToolCallsCodeObject.TypeValue
        public var codeInterpreter: OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter

        public init(id: String, codeInterpreter: OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter) {
            self.id = id
            self.codeInterpreter = codeInterpreter
            self.type = .codeInterpreter
        }

        private init(id: String, type: OpenAI.RunStepDetailsToolCallsCodeObject.TypeValue, codeInterpreter: OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter) {
            self.id = id
            self.type = type
            self.codeInterpreter = codeInterpreter
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsCodeObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter.Outputs {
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

extension OpenAI.RunStepDetailsToolCallsCodeObject.CodeInterpreter {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case runStepDetailsToolCallsCodeOutputLogsObject(OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject)
        indirect case runStepDetailsToolCallsCodeOutputImageObject(OpenAI.RunStepDetailsToolCallsCodeOutputImageObject)
        case other(JSON)
    }
}

extension OpenAI.RunStepDetailsToolCallsCodeObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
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
