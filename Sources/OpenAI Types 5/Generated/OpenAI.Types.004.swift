public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsesFunctionCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponsesFunctionCallOutputItemParam.TypeValue
        public var output: [OpenAI.ResponsesFunctionCallOutputItemParam.Output]
        public var id: String?
        public var callId: String?
        public var name: String?
        public var namespace: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.ResponsesFunctionCallOutputItemParam.Status?

        public init(
            output: [OpenAI.ResponsesFunctionCallOutputItemParam.Output],
            id: String? = nil,
            callId: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.ResponsesFunctionCallOutputItemParam.Status? = nil
        ) {
            self.output = output
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            type: OpenAI.ResponsesFunctionCallOutputItemParam.TypeValue,
            output: [OpenAI.ResponsesFunctionCallOutputItemParam.Output],
            id: String?,
            callId: String?,
            name: String?,
            namespace: String?,
            caller: OpenAI.ToolCallCallerParam?,
            status: OpenAI.ResponsesFunctionCallOutputItemParam.Status?
        ) {
            self.type = type
            self.output = output
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.caller = caller
            self.status = status
        }
    }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam.Output.InputAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam.Output.InputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContentParam(try OpenAI.InputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContentParamAutoParam(try OpenAI.InputImageContentParamAutoParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContentParam(try OpenAI.InputFileContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try OpenAI.ResponsesFunctionCallOutputItemParam.Output.InputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputTextContentParam(let value): try OpenAI.InputTextContentParam.coder.json(value)
                case .inputImageContentParamAutoParam(let value): try OpenAI.InputImageContentParamAutoParam.coder.json(value)
                case .inputFileContentParam(let value): try OpenAI.InputFileContentParam.coder.json(value)
                case .inputAudio(let value): try OpenAI.ResponsesFunctionCallOutputItemParam.Output.InputAudio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponsesFunctionCallOutputItemParam.Output.InputAudio.TypeValue
        public var audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var format: OpenAI.InputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        public var fileId: String?

        public init(
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            format: OpenAI.InputAudioFormat? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil,
            fileId: String? = nil
        ) {
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.fileId = fileId
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.ResponsesFunctionCallOutputItemParam.Output.InputAudio.TypeValue,
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            format: OpenAI.InputAudioFormat?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?,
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

extension OpenAI.ResponsesFunctionCallOutputItemParam.Status {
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

extension OpenAI.ResponsesFunctionCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContentParam(OpenAI.InputTextContentParam)
        indirect case inputImageContentParamAutoParam(OpenAI.InputImageContentParamAutoParam)
        indirect case inputFileContentParam(OpenAI.InputFileContentParam)
        indirect case inputAudio(OpenAI.ResponsesFunctionCallOutputItemParam.Output.InputAudio)
        case other(JSON)
    }
}

extension OpenAI.ResponsesFunctionCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
