public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMessage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMessage.TypeValue
        public var id: String
        public var status: OpenAI.BetaMessage.Status
        public var role: OpenAI.BetaMessage.Role
        public var content: [OpenAI.BetaMessage.Content]
        public var agent: OpenAI.BetaAgentTag?
        public var phase: OpenAI.BetaMessage.Phase?

        public init(
            id: String,
            status: OpenAI.BetaMessage.Status,
            role: OpenAI.BetaMessage.Role,
            content: [OpenAI.BetaMessage.Content],
            agent: OpenAI.BetaAgentTag? = nil,
            phase: OpenAI.BetaMessage.Phase? = nil
        ) {
            self.id = id
            self.status = status
            self.role = role
            self.content = content
            self.agent = agent
            self.phase = phase
            self.type = .message
        }

        private init(
            type: OpenAI.BetaMessage.TypeValue,
            id: String,
            status: OpenAI.BetaMessage.Status,
            role: OpenAI.BetaMessage.Role,
            content: [OpenAI.BetaMessage.Content],
            agent: OpenAI.BetaAgentTag?,
            phase: OpenAI.BetaMessage.Phase?
        ) {
            self.type = type
            self.id = id
            self.status = status
            self.role = role
            self.content = content
            self.agent = agent
            self.phase = phase
        }
    }
}

extension OpenAI.BetaMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMessage.Status {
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

extension OpenAI.BetaMessage.Role {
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

extension OpenAI.BetaMessage.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .betaOutputTextContent(try OpenAI.BetaOutputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContent(try OpenAI.BetaInputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .betaTextContent(try OpenAI.BetaTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("summary_text") { return .betaSummaryTextContent(try OpenAI.BetaSummaryTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_text") { return .betaReasoningTextContent(try OpenAI.BetaReasoningTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .betaRefusalContent(try OpenAI.BetaRefusalContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContent(try OpenAI.BetaInputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_screenshot") { return .betaComputerScreenshotContent(try OpenAI.BetaComputerScreenshotContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("encrypted_content") { return .betaEncryptedContent(try OpenAI.BetaEncryptedContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContent(try OpenAI.BetaInputFileContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaInputTextContent(let value): try OpenAI.BetaInputTextContent.coder.json(value)
                case .betaOutputTextContent(let value): try OpenAI.BetaOutputTextContent.coder.json(value)
                case .betaTextContent(let value): try OpenAI.BetaTextContent.coder.json(value)
                case .betaSummaryTextContent(let value): try OpenAI.BetaSummaryTextContent.coder.json(value)
                case .betaReasoningTextContent(let value): try OpenAI.BetaReasoningTextContent.coder.json(value)
                case .betaRefusalContent(let value): try OpenAI.BetaRefusalContent.coder.json(value)
                case .betaInputImageContent(let value): try OpenAI.BetaInputImageContent.coder.json(value)
                case .betaComputerScreenshotContent(let value): try OpenAI.BetaComputerScreenshotContent.coder.json(value)
                case .betaInputFileContent(let value): try OpenAI.BetaInputFileContent.coder.json(value)
                case .betaEncryptedContent(let value): try OpenAI.BetaEncryptedContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaMessage.Phase {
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

extension OpenAI.BetaMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.BetaMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.BetaMessage {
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

extension OpenAI.BetaMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContent(OpenAI.BetaInputTextContent)
        indirect case betaOutputTextContent(OpenAI.BetaOutputTextContent)
        indirect case betaTextContent(OpenAI.BetaTextContent)
        indirect case betaSummaryTextContent(OpenAI.BetaSummaryTextContent)
        indirect case betaReasoningTextContent(OpenAI.BetaReasoningTextContent)
        indirect case betaRefusalContent(OpenAI.BetaRefusalContent)
        indirect case betaInputImageContent(OpenAI.BetaInputImageContent)
        indirect case betaComputerScreenshotContent(OpenAI.BetaComputerScreenshotContent)
        indirect case betaInputFileContent(OpenAI.BetaInputFileContent)
        indirect case betaEncryptedContent(OpenAI.BetaEncryptedContent)
        case other(JSON)
    }
}

extension OpenAI.BetaMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}
