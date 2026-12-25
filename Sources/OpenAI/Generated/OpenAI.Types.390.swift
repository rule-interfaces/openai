public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaDirectToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callerId: String

        public init(type: String, callerId: String) {
            self.type = type
            self.callerId = callerId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFormatText: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTextResponseFormatJsonSchema: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var schema: JSON
        public var description: String?
        public var strict: Bool?

        public init(type: String, name: String, schema: JSON, description: String? = nil, strict: Bool? = nil) {
            self.type = type
            self.name = name
            self.schema = schema
            self.description = description
            self.strict = strict
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFormatJsonObject: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    public enum InputContent: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .inputImageContent(try OpenAI.InputImageContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .inputFileContent(try OpenAI.InputFileContent.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                    case .inputImageContent(let value): try OpenAI.InputImageContent.coder.json(value)
                    case .inputFileContent(let value): try OpenAI.InputFileContent.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
