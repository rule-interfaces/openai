public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String
        public var output: String?
        public var error: OpenAI.MCPToolCallError?
        public var status: OpenAI.MCPToolCall.Status?
        public var approvalRequestId: String?

        public init(
            type: String,
            id: String,
            serverLabel: String,
            name: String,
            arguments: String,
            output: String? = nil,
            error: OpenAI.MCPToolCallError? = nil,
            status: OpenAI.MCPToolCall.Status? = nil,
            approvalRequestId: String? = nil
        ) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.output = output
            self.error = error
            self.status = status
            self.approvalRequestId = approvalRequestId
        }
    }
}

extension OpenAI.MCPToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case calling
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                case "calling": .calling
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .calling: "calling"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum FunctionAndCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        indirect case toolAudioContent(OpenAI.ToolAudioContent)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .inputImageContent(try OpenAI.InputImageContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .inputFileContent(try OpenAI.InputFileContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_audio") { return .toolAudioContent(try OpenAI.ToolAudioContent.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                    case .inputImageContent(let value): try OpenAI.InputImageContent.coder.json(value)
                    case .inputFileContent(let value): try OpenAI.InputFileContent.coder.json(value)
                    case .toolAudioContent(let value): try OpenAI.ToolAudioContent.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
