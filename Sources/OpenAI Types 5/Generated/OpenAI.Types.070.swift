public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RunStepDetailsToolCallsObject.TypeValue
        public var toolCalls: [OpenAI.RunStepDetailsToolCallsObject.ToolCalls]

        public init(toolCalls: [OpenAI.RunStepDetailsToolCallsObject.ToolCalls]) {
            self.toolCalls = toolCalls
            self.type = .toolCalls
        }

        private init(type: OpenAI.RunStepDetailsToolCallsObject.TypeValue, toolCalls: [OpenAI.RunStepDetailsToolCallsObject.ToolCalls]) {
            self.type = type
            self.toolCalls = toolCalls
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDetailsToolCallsObject.ToolCalls {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("code_interpreter") { return .runStepDetailsToolCallsCodeObject(try OpenAI.RunStepDetailsToolCallsCodeObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") {
                    return .runStepDetailsToolCallsFileSearchObject(try OpenAI.RunStepDetailsToolCallsFileSearchObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function") { return .runStepDetailsToolCallsFunctionObject(try OpenAI.RunStepDetailsToolCallsFunctionObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStepDetailsToolCallsCodeObject(let value): try OpenAI.RunStepDetailsToolCallsCodeObject.coder.json(value)
                case .runStepDetailsToolCallsFileSearchObject(let value): try OpenAI.RunStepDetailsToolCallsFileSearchObject.coder.json(value)
                case .runStepDetailsToolCallsFunctionObject(let value): try OpenAI.RunStepDetailsToolCallsFunctionObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStepDetailsToolCallsObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolCalls = "tool_calls"
    }
}

extension OpenAI.RunStepDetailsToolCallsObject {
    public enum ToolCalls: Hashable, Sendable, JSON.Coded {
        indirect case runStepDetailsToolCallsCodeObject(OpenAI.RunStepDetailsToolCallsCodeObject)
        indirect case runStepDetailsToolCallsFileSearchObject(OpenAI.RunStepDetailsToolCallsFileSearchObject)
        indirect case runStepDetailsToolCallsFunctionObject(OpenAI.RunStepDetailsToolCallsFunctionObject)
        case other(JSON)
    }
}
