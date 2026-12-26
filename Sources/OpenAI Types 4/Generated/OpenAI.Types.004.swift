public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponsesFunctionCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponsesFunctionCallOutputItemParam.TypeValue
        public var output: [OpenAI.BetaResponsesFunctionCallOutputItemParam.Output]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var status: OpenAI.BetaResponsesFunctionCallOutputItemParam.Status?

        public init(
            output: [OpenAI.BetaResponsesFunctionCallOutputItemParam.Output],
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            status: OpenAI.BetaResponsesFunctionCallOutputItemParam.Status? = nil
        ) {
            self.output = output
            self.agent = agent
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            type: OpenAI.BetaResponsesFunctionCallOutputItemParam.TypeValue,
            output: [OpenAI.BetaResponsesFunctionCallOutputItemParam.Output],
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            callId: String?,
            name: String?,
            namespace: String?,
            caller: OpenAI.BetaToolCallCallerParam?,
            status: OpenAI.BetaResponsesFunctionCallOutputItemParam.Status?
        ) {
            self.type = type
            self.output = output
            self.agent = agent
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
        }
    }
}

extension OpenAI.BetaResponsesFunctionCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponsesFunctionCallOutputItemParam.Output.InputAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponsesFunctionCallOutputItemParam.Output.InputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}

extension OpenAI.BetaResponsesFunctionCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContentParam(try OpenAI.BetaInputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContentParamAutoParam(try OpenAI.BetaInputImageContentParamAutoParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContentParam(try OpenAI.BetaInputFileContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try OpenAI.BetaResponsesFunctionCallOutputItemParam.Output.InputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaInputTextContentParam(let value): try OpenAI.BetaInputTextContentParam.coder.json(value)
                case .betaInputImageContentParamAutoParam(let value): try OpenAI.BetaInputImageContentParamAutoParam.coder.json(value)
                case .betaInputFileContentParam(let value): try OpenAI.BetaInputFileContentParam.coder.json(value)
                case .inputAudio(let value): try OpenAI.BetaResponsesFunctionCallOutputItemParam.Output.InputAudio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaResponsesFunctionCallOutputItemParam.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponsesFunctionCallOutputItemParam.Output.InputAudio.TypeValue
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
            type: OpenAI.BetaResponsesFunctionCallOutputItemParam.Output.InputAudio.TypeValue,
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

extension OpenAI.BetaResponsesFunctionCallOutputItemParam.Status {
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

extension OpenAI.BetaResponsesFunctionCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension OpenAI.BetaResponsesFunctionCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContentParam(OpenAI.BetaInputTextContentParam)
        indirect case betaInputImageContentParamAutoParam(OpenAI.BetaInputImageContentParamAutoParam)
        indirect case betaInputFileContentParam(OpenAI.BetaInputFileContentParam)
        indirect case inputAudio(OpenAI.BetaResponsesFunctionCallOutputItemParam.Output.InputAudio)
        case other(JSON)
    }
}

extension OpenAI.BetaResponsesFunctionCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
