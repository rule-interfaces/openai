public import JSON
public import JSON_Macros

extension OpenAI {
    public enum MCPToolCallError: Hashable, Sendable, JSON.Coded {
        indirect case mCPProtocolError(OpenAI.MCPProtocolError)
        indirect case mCPToolExecutionError(OpenAI.MCPToolExecutionError)
        indirect case hTTPError(OpenAI.HTTPError)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("mcp_protocol_error") { return .mCPProtocolError(try OpenAI.MCPProtocolError.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("http_error") { return .hTTPError(try OpenAI.HTTPError.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp_tool_execution_error") { return .mCPToolExecutionError(try OpenAI.MCPToolExecutionError.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .mCPProtocolError(let value): try OpenAI.MCPProtocolError.coder.json(value)
                    case .mCPToolExecutionError(let value): try OpenAI.MCPToolExecutionError.coder.json(value)
                    case .hTTPError(let value): try OpenAI.HTTPError.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolAudioContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var audioUrl: String?
        public var fileId: String?
        public var format: OpenAI.ReturnedInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, audioUrl: String? = nil, fileId: String? = nil, format: OpenAI.ReturnedInputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTextContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var annotations: [OpenAI.Annotation]
        public var logprobs: [OpenAI.LogProb]

        public init(type: String, text: String, annotations: [OpenAI.Annotation], logprobs: [OpenAI.LogProb]) {
            self.type = type
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
        }
    }
}
