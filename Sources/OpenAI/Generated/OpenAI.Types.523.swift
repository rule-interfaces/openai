public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceOptions: Hashable, Sendable, JSON.Coded {
        public var toolChoice: OpenAI.ToolChoice?
        public var model: String?

        public init(toolChoice: OpenAI.ToolChoice? = nil, model: String? = nil) {
            self.toolChoice = toolChoice
            self.model = model
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseOutputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var annotations: [OpenAI.ResponseOutputText.Annotations]

        public init(type: String, text: String, annotations: [OpenAI.ResponseOutputText.Annotations]) {
            self.type = type
            self.text = text
            self.annotations = annotations
        }
    }
}

extension OpenAI.ResponseOutputText {
    public enum Annotations: Hashable, Sendable, JSON.Coded {
        indirect case fileAnnotation(OpenAI.FileAnnotation)
        indirect case urlAnnotation(OpenAI.UrlAnnotation)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("file") { return .fileAnnotation(try OpenAI.FileAnnotation.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("url") { return .urlAnnotation(try OpenAI.UrlAnnotation.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .fileAnnotation(let value): try OpenAI.FileAnnotation.coder.json(value)
                    case .urlAnnotation(let value): try OpenAI.UrlAnnotation.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskGroupTask: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.TaskGroupTask.TypeValue
        public var heading: String?
        public var summary: String?

        public init(type: OpenAI.TaskGroupTask.TypeValue, heading: String? = nil, summary: String? = nil) {
            self.type = type
            self.heading = heading
            self.summary = summary
        }
    }
}

extension OpenAI.TaskGroupTask {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case custom
        case thought
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "custom": .custom
                case "thought": .thought
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .custom: "custom"
            case .thought: "thought"
            case .other(let value): value
            }
        }
    }
}
