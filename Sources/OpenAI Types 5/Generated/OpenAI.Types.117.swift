public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAgentMessage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaAgentMessage.TypeValue
        public var id: String
        public var author: String
        public var recipient: String
        public var content: [OpenAI.BetaAgentMessage.Content]
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, author: String, recipient: String, content: [OpenAI.BetaAgentMessage.Content], agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.author = author
            self.recipient = recipient
            self.content = content
            self.agent = agent
            self.type = .agentMessage
        }

        private init(type: OpenAI.BetaAgentMessage.TypeValue, id: String, author: String, recipient: String, content: [OpenAI.BetaAgentMessage.Content], agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.author = author
            self.recipient = recipient
            self.content = content
            self.agent = agent
        }
    }
}

extension OpenAI.BetaAgentMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaAgentMessage.Content {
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

extension OpenAI.BetaAgentMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentMessage = "agent_message"
    }
}

extension OpenAI.BetaAgentMessage {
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
