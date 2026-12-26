public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDeltaStepDetailsToolCallsObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RunStepDeltaStepDetailsToolCallsObject.TypeValue
        public var toolCalls: [OpenAI.RunStepDeltaStepDetailsToolCallsObject.ToolCalls]?

        public init(toolCalls: [OpenAI.RunStepDeltaStepDetailsToolCallsObject.ToolCalls]? = nil) {
            self.toolCalls = toolCalls
            self.type = .toolCalls
        }

        private init(type: OpenAI.RunStepDeltaStepDetailsToolCallsObject.TypeValue, toolCalls: [OpenAI.RunStepDeltaStepDetailsToolCallsObject.ToolCalls]?) {
            self.type = type
            self.toolCalls = toolCalls
        }
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsObject.ToolCalls {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_search") {
                    return .runStepDeltaStepDetailsToolCallsFileSearchObject(try OpenAI.RunStepDeltaStepDetailsToolCallsFileSearchObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("code_interpreter") {
                    return .runStepDeltaStepDetailsToolCallsCodeObject(try OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function") {
                    return .runStepDeltaStepDetailsToolCallsFunctionObject(try OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStepDeltaStepDetailsToolCallsCodeObject(let value): try OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject.coder.json(value)
                case .runStepDeltaStepDetailsToolCallsFileSearchObject(let value): try OpenAI.RunStepDeltaStepDetailsToolCallsFileSearchObject.coder.json(value)
                case .runStepDeltaStepDetailsToolCallsFunctionObject(let value): try OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolCalls = "tool_calls"
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsObject {
    public enum ToolCalls: Hashable, Sendable, JSON.Coded {
        indirect case runStepDeltaStepDetailsToolCallsCodeObject(OpenAI.RunStepDeltaStepDetailsToolCallsCodeObject)
        indirect case runStepDeltaStepDetailsToolCallsFileSearchObject(OpenAI.RunStepDeltaStepDetailsToolCallsFileSearchObject)
        indirect case runStepDeltaStepDetailsToolCallsFunctionObject(OpenAI.RunStepDeltaStepDetailsToolCallsFunctionObject)
        case other(JSON)
    }
}
