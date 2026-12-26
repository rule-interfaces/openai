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
    public struct ResponsesCustomToolCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.ResponsesCustomToolCallOutputItemParam.TypeValue
        public var output: [OpenAI.ResponsesCustomToolCallOutputItemParam.Output]
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.ResponsesCustomToolCallOutputItemParam.Status?

        public init(
            callId: String,
            output: [OpenAI.ResponsesCustomToolCallOutputItemParam.Output],
            id: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.ResponsesCustomToolCallOutputItemParam.Status? = nil
        ) {
            self.callId = callId
            self.output = output
            self.id = id
            self.caller = caller
            self.status = status
            self.type = .customToolCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.ResponsesCustomToolCallOutputItemParam.TypeValue,
            output: [OpenAI.ResponsesCustomToolCallOutputItemParam.Output],
            id: String?,
            caller: OpenAI.ToolCallCallerParam?,
            status: OpenAI.ResponsesCustomToolCallOutputItemParam.Status?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.id = id
            self.caller = caller
            self.status = status
        }
    }
}

extension OpenAI.ResponsesCustomToolCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponsesCustomToolCallOutputItemParam.Output.InputAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponsesCustomToolCallOutputItemParam.Output.InputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}

extension OpenAI.ResponsesCustomToolCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContentParam(try OpenAI.InputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContentParamAutoParam(try OpenAI.InputImageContentParamAutoParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContentParam(try OpenAI.InputFileContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try OpenAI.ResponsesCustomToolCallOutputItemParam.Output.InputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputTextContentParam(let value): try OpenAI.InputTextContentParam.coder.json(value)
                case .inputImageContentParamAutoParam(let value): try OpenAI.InputImageContentParamAutoParam.coder.json(value)
                case .inputFileContentParam(let value): try OpenAI.InputFileContentParam.coder.json(value)
                case .inputAudio(let value): try OpenAI.ResponsesCustomToolCallOutputItemParam.Output.InputAudio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ResponsesCustomToolCallOutputItemParam.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponsesCustomToolCallOutputItemParam.Output.InputAudio.TypeValue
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
            type: OpenAI.ResponsesCustomToolCallOutputItemParam.Output.InputAudio.TypeValue,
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

extension OpenAI.ResponsesCustomToolCallOutputItemParam.Status {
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

extension OpenAI.ResponsesCustomToolCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension OpenAI.ResponsesCustomToolCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContentParam(OpenAI.InputTextContentParam)
        indirect case inputImageContentParamAutoParam(OpenAI.InputImageContentParamAutoParam)
        indirect case inputFileContentParam(OpenAI.InputFileContentParam)
        indirect case inputAudio(OpenAI.ResponsesCustomToolCallOutputItemParam.Output.InputAudio)
        case other(JSON)
    }
}

extension OpenAI.ResponsesCustomToolCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
