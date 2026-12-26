public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDeltaStepDetailsToolCallsCodeObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.TypeValue
        public var id: String?
        public var codeInterpreter: OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.CodeInterpreter?

        public init(index: Int64, id: String? = nil, codeInterpreter: OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.CodeInterpreter? = nil) {
            self.index = index
            self.id = id
            self.codeInterpreter = codeInterpreter
            self.type = .codeInterpreter
        }

        private init(
            index: Int64,
            type: OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.TypeValue,
            id: String?,
            codeInterpreter: OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.CodeInterpreter?
        ) {
            self.index = index
            self.type = type
            self.id = id
            self.codeInterpreter = codeInterpreter
        }
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.CodeInterpreter.Outputs {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("logs") {
                    return .runStepDeltaStepDetailsToolCallsCodeOutputLogsObject(try OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputLogsObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("image") {
                    return .runStepDeltaStepDetailsToolCallsCodeOutputImageObject(try OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStepDeltaStepDetailsToolCallsCodeOutputLogsObject(let value): try OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputLogsObject.coder.json(value)
                case .runStepDeltaStepDetailsToolCallsCodeOutputImageObject(let value): try OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.CodeInterpreter {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case runStepDeltaStepDetailsToolCallsCodeOutputLogsObject(OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputLogsObject)
        indirect case runStepDeltaStepDetailsToolCallsCodeOutputImageObject(OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject)
        case other(JSON)
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var input: String?
        public var outputs: [OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.CodeInterpreter.Outputs]?

        public init(input: String? = nil, outputs: [OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.CodeInterpreter.Outputs]? = nil) {
            self.input = input
            self.outputs = outputs
        }
    }
}
