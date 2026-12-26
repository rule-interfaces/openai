public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponsesCustomToolCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaResponsesCustomToolCallOutputItemParam.TypeValue
        public var output: [OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var status: OpenAI.BetaResponsesCustomToolCallOutputItemParam.Status?

        public init(
            callId: String,
            output: [OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output],
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            status: OpenAI.BetaResponsesCustomToolCallOutputItemParam.Status? = nil
        ) {
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
            self.status = status
            self.type = .customToolCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.BetaResponsesCustomToolCallOutputItemParam.TypeValue,
            output: [OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output],
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            caller: OpenAI.BetaToolCallCallerParam?,
            status: OpenAI.BetaResponsesCustomToolCallOutputItemParam.Status?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
            self.status = status
        }
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.InputAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.InputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContentParam(try OpenAI.BetaInputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContentParamAutoParam(try OpenAI.BetaInputImageContentParamAutoParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContentParam(try OpenAI.BetaInputFileContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.InputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaInputTextContentParam(let value): try OpenAI.BetaInputTextContentParam.coder.json(value)
                case .betaInputImageContentParamAutoParam(let value): try OpenAI.BetaInputImageContentParamAutoParam.coder.json(value)
                case .betaInputFileContentParam(let value): try OpenAI.BetaInputFileContentParam.coder.json(value)
                case .inputAudio(let value): try OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.InputAudio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.InputAudio.TypeValue
        public var audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var format: OpenAI.BetaInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?
        public var fileId: String?

        public init(
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            format: OpenAI.BetaInputAudioFormat? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil,
            fileId: String? = nil
        ) {
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.fileId = fileId
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.InputAudio.TypeValue,
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            format: OpenAI.BetaInputAudioFormat?,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?,
            fileId: String?
        ) {
            self.type = type
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.fileId = fileId
        }
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam.Status {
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

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContentParam(OpenAI.BetaInputTextContentParam)
        indirect case betaInputImageContentParamAutoParam(OpenAI.BetaInputImageContentParamAutoParam)
        indirect case betaInputFileContentParam(OpenAI.BetaInputFileContentParam)
        indirect case inputAudio(OpenAI.BetaResponsesCustomToolCallOutputItemParam.Output.InputAudio)
        case other(JSON)
    }
}

extension OpenAI.BetaResponsesCustomToolCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
