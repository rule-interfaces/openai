public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.Message.TypeValue
        public var id: String
        public var status: OpenAI.Message.Status
        public var role: OpenAI.Message.Role
        public var content: [OpenAI.Message.Content]
        public var phase: OpenAI.Message.Phase?

        public init(id: String, status: OpenAI.Message.Status, role: OpenAI.Message.Role, content: [OpenAI.Message.Content], phase: OpenAI.Message.Phase? = nil) {
            self.id = id
            self.status = status
            self.role = role
            self.content = content
            self.phase = phase
            self.type = .message
        }

        private init(type: OpenAI.Message.TypeValue, id: String, status: OpenAI.Message.Status, role: OpenAI.Message.Role, content: [OpenAI.Message.Content], phase: OpenAI.Message.Phase?) {
            self.type = type
            self.id = id
            self.status = status
            self.role = role
            self.content = content
            self.phase = phase
        }
    }
}

extension OpenAI.Message.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.Message.Status {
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

extension OpenAI.Message.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            case "critic": .critic
            case "discriminator": .discriminator
            case "developer": .developer
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .critic: "critic"
        case .discriminator: "discriminator"
        case .developer: "developer"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension OpenAI.Message.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .outputTextContent(try OpenAI.OutputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textContent(try OpenAI.TextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("summary_text") { return .summaryTextContent(try OpenAI.SummaryTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_text") { return .reasoningTextContent(try OpenAI.ReasoningTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .refusalContent(try OpenAI.RefusalContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContent(try OpenAI.InputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_screenshot") { return .computerScreenshotContent(try OpenAI.ComputerScreenshotContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContent(try OpenAI.InputFileContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                case .outputTextContent(let value): try OpenAI.OutputTextContent.coder.json(value)
                case .textContent(let value): try OpenAI.TextContent.coder.json(value)
                case .summaryTextContent(let value): try OpenAI.SummaryTextContent.coder.json(value)
                case .reasoningTextContent(let value): try OpenAI.ReasoningTextContent.coder.json(value)
                case .refusalContent(let value): try OpenAI.RefusalContent.coder.json(value)
                case .inputImageContent(let value): try OpenAI.InputImageContent.coder.json(value)
                case .computerScreenshotContent(let value): try OpenAI.ComputerScreenshotContent.coder.json(value)
                case .inputFileContent(let value): try OpenAI.InputFileContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.Message.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commentary": .commentary
            case "final_answer": .finalAnswer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commentary: "commentary"
        case .finalAnswer: "final_answer"
        case .other(let value): value
        }
    }
}

extension OpenAI.Message {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.Message {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.Message {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case user
        case assistant
        case system
        case critic
        case discriminator
        case developer
        case tool
        case other(String)
    }
}

extension OpenAI.Message {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case outputTextContent(OpenAI.OutputTextContent)
        indirect case textContent(OpenAI.TextContent)
        indirect case summaryTextContent(OpenAI.SummaryTextContent)
        indirect case reasoningTextContent(OpenAI.ReasoningTextContent)
        indirect case refusalContent(OpenAI.RefusalContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case computerScreenshotContent(OpenAI.ComputerScreenshotContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        case other(JSON)
    }
}

extension OpenAI.Message {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}
