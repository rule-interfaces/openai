public import JSON
public import JSON_Macros

extension OpenAI {
    public enum BetaFunctionAndCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContent(OpenAI.BetaInputTextContent)
        indirect case betaInputImageContent(OpenAI.BetaInputImageContent)
        indirect case betaInputFileContent(OpenAI.BetaInputFileContent)
        indirect case betaToolAudioContent(OpenAI.BetaToolAudioContent)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContent(try OpenAI.BetaInputTextContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContent(try OpenAI.BetaInputImageContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContent(try OpenAI.BetaInputFileContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_audio") { return .betaToolAudioContent(try OpenAI.BetaToolAudioContent.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaInputTextContent(let value): try OpenAI.BetaInputTextContent.coder.json(value)
                    case .betaInputImageContent(let value): try OpenAI.BetaInputImageContent.coder.json(value)
                    case .betaInputFileContent(let value): try OpenAI.BetaInputFileContent.coder.json(value)
                    case .betaToolAudioContent(let value): try OpenAI.BetaToolAudioContent.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPromptCacheBreakpointParam: Hashable, Sendable, JSON.Coded {
        public var mode: String
        public var ttl: OpenAI.BetaPromptCacheBreakpointParam.Ttl?

        public init(mode: String, ttl: OpenAI.BetaPromptCacheBreakpointParam.Ttl? = nil) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.BetaPromptCacheBreakpointParam {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _30M
        case _12H
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "30m": ._30M
                case "12h": ._12H
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._30M: "30m"
            case ._12H: "12h"
            case .other(let value): value
            }
        }
    }
}
