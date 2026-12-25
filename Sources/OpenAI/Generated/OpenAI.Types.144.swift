public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedThreadResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ThreadResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ThreadResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    public enum DecisionInput: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.DecisionInput.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.DecisionInput.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.DecisionInput.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.DecisionInput {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case decisionInputMessage(OpenAI.DecisionInputMessage)
        indirect case decisionInputFunctionCall(OpenAI.DecisionInputFunctionCall)
        indirect case decisionInputFunctionCallOutput(OpenAI.DecisionInputFunctionCallOutput)
        indirect case decisionInputCustomToolCall(OpenAI.DecisionInputCustomToolCall)
        indirect case decisionInputCustomToolCallOutput(OpenAI.DecisionInputCustomToolCallOutput)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function_call") { return .decisionInputFunctionCall(try OpenAI.DecisionInputFunctionCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_tool_call") { return .decisionInputCustomToolCall(try OpenAI.DecisionInputCustomToolCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function_call_output") { return .decisionInputFunctionCallOutput(try OpenAI.DecisionInputFunctionCallOutput.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_tool_call_output") {
                        return .decisionInputCustomToolCallOutput(try OpenAI.DecisionInputCustomToolCallOutput.coder.parse(json: json))
                    }
                    if json.isObject { return .decisionInputMessage(try OpenAI.DecisionInputMessage.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .decisionInputMessage(let value): try OpenAI.DecisionInputMessage.coder.json(value)
                    case .decisionInputFunctionCall(let value): try OpenAI.DecisionInputFunctionCall.coder.json(value)
                    case .decisionInputFunctionCallOutput(let value): try OpenAI.DecisionInputFunctionCallOutput.coder.json(value)
                    case .decisionInputCustomToolCall(let value): try OpenAI.DecisionInputCustomToolCall.coder.json(value)
                    case .decisionInputCustomToolCallOutput(let value): try OpenAI.DecisionInputCustomToolCallOutput.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
