public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsMessageCreationObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var messageCreation: OpenAI.RunStepDetailsMessageCreationObject.MessageCreation

        public init(type: String, messageCreation: OpenAI.RunStepDetailsMessageCreationObject.MessageCreation) {
            self.type = type
            self.messageCreation = messageCreation
        }
    }
}

extension OpenAI.RunStepDetailsMessageCreationObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageCreation: Hashable, Sendable, JSON.Coded {
        public var messageId: String

        public init(messageId: String) {
            self.messageId = messageId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var toolCalls: [OpenAI.RunStepDetailsToolCallsObject.ToolCalls]

        public init(type: String, toolCalls: [OpenAI.RunStepDetailsToolCallsObject.ToolCalls]) {
            self.type = type
            self.toolCalls = toolCalls
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsObject {
    public enum ToolCalls: Hashable, Sendable, JSON.Coded {
        indirect case runStepDetailsToolCallsCodeObject(OpenAI.RunStepDetailsToolCallsCodeObject)
        indirect case runStepDetailsToolCallsFileSearchObject(OpenAI.RunStepDetailsToolCallsFileSearchObject)
        indirect case runStepDetailsToolCallsFunctionObject(OpenAI.RunStepDetailsToolCallsFunctionObject)
        case other(JSON)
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
}
