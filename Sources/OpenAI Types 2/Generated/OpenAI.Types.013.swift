public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum ModelIdsShared: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ModelIdsShared.Choice)
        case other(JSON)
    }
}

extension OpenAI.ModelIdsShared.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-6-astra": .gpt6Astra
            case "gpt-6.2-astra": .gpt62Astra
            case "gpt-6.3-astra": .gpt63Astra
            case "gpt-6.1-sol": .gpt61Sol
            case "gpt-6.2-sol": .gpt62Sol
            case "gpt-6.1-terra": .gpt61Terra
            case "gpt-6-sol": .gpt6Sol
            case "gpt-6-luna": .gpt6Luna
            case "gpt-5.6-sol": .gpt56Sol
            case "gpt-5.6-terra": .gpt56Terra
            case "gpt-5.6-luna": .gpt56Luna
            case "gpt-5.5": .gpt55
            case "gpt-5.5-2026-04-23": .gpt5520260423
            case "gpt-5.4": .gpt54
            case "gpt-5.4-mini": .gpt54Mini
            case "gpt-5.4-nano": .gpt54Nano
            case "gpt-5.4-mini-2026-03-17": .gpt54Mini202603MinusOne7
            case "gpt-5.4-nano-2026-03-17": .gpt54Nano202603MinusOne7
            case "gpt-5.3-chat-latest": .gpt53ChatLatest
            case "gpt-5.2": .gpt52
            case "gpt-5.2-2025-12-11": .gpt522025MinusOne2minusOne1
            case "gpt-5.2-chat-latest": .gpt52ChatLatest
            case "gpt-5.2-pro": .gpt52Pro
            case "gpt-5.2-pro-2025-12-11": .gpt52Pro2025MinusOne2minusOne1
            case "gpt-5.1": .gpt51
            case "gpt-5.1-2025-11-13": .gpt512025MinusOne1minusOne3
            case "gpt-5.1-codex": .gpt51Codex
            case "gpt-5.1-mini": .gpt51Mini
            case "gpt-5.1-chat-latest": .gpt51ChatLatest
            case "gpt-5": .gpt5
            case "gpt-5-mini": .gpt5Mini
            case "gpt-5-nano": .gpt5Nano
            case "gpt-5-2025-08-07": .gpt520250807
            case "gpt-5-mini-2025-08-07": .gpt5Mini20250807
            case "gpt-5-nano-2025-08-07": .gpt5Nano20250807
            case "gpt-5-chat-latest": .gpt5ChatLatest
            case "gpt-4.1": .gpt41
            case "gpt-4.1-mini": .gpt41Mini
            case "gpt-4.1-nano": .gpt41Nano
            case "gpt-4.1-2025-04-14": .gpt41202504MinusOne4
            case "gpt-4.1-mini-2025-04-14": .gpt41Mini202504MinusOne4
            case "gpt-4.1-nano-2025-04-14": .gpt41Nano202504MinusOne4
            case "o4-mini": .o4Mini
            case "o4-mini-2025-04-16": .o4Mini202504MinusOne6
            case "o3": .o3
            case "o3-2025-04-16": .o3202504MinusOne6
            case "o3-mini": .o3Mini
            case "o3-mini-2025-01-31": .o3Mini20250131
            case "o1": .o1
            case "o1-2024-12-17": .o12024MinusOne2minusOne7
            case "o1-preview": .o1Preview
            case "o1-preview-2024-09-12": .o1Preview202409MinusOne2
            case "o1-mini": .o1Mini
            case "o1-mini-2024-09-12": .o1Mini202409MinusOne2
            case "gpt-4o": .gpt4O
            case "gpt-4o-2024-11-20": .gpt4O2024MinusOne120
            case "gpt-4o-2024-08-06": .gpt4O20240806
            case "gpt-4o-2024-05-13": .gpt4O202405MinusOne3
            case "gpt-audio-mini": .gptAudioMini
            case "gpt-audio-mini-2025-12-15": .gptAudioMini2025MinusOne2minusOne5
            case "gpt-4o-audio-preview": .gpt4OAudioPreview
            case "gpt-4o-audio-preview-2024-10-01": .gpt4OAudioPreview2024MinusOne001
            case "gpt-4o-audio-preview-2024-12-17": .gpt4OAudioPreview2024MinusOne2minusOne7
            case "gpt-4o-audio-preview-2025-06-03": .gpt4OAudioPreview20250603
            case "gpt-4o-mini-audio-preview": .gpt4OMiniAudioPreview
            case "gpt-4o-mini-audio-preview-2024-12-17": .gpt4OMiniAudioPreview2024MinusOne2minusOne7
            case "gpt-4o-search-preview": .gpt4OSearchPreview
            case "gpt-4o-mini-search-preview": .gpt4OMiniSearchPreview
            case "gpt-4o-search-preview-2025-03-11": .gpt4OSearchPreview202503MinusOne1
            case "gpt-4o-mini-search-preview-2025-03-11": .gpt4OMiniSearchPreview202503MinusOne1
            case "chatgpt-4o-latest": .chatgpt4OLatest
            case "codex-mini-latest": .codexMiniLatest
            case "gpt-4o-mini": .gpt4OMini
            case "gpt-4o-mini-2024-07-18": .gpt4OMini202407MinusOne8
            case "gpt-4-turbo": .gpt4Turbo
            case "gpt-4-turbo-2024-04-09": .gpt4Turbo20240409
            case "gpt-4-0125-preview": .gpt40125Preview
            case "gpt-4-turbo-preview": .gpt4TurboPreview
            case "gpt-4-1106-preview": .gpt4MinusOne106Preview
            case "gpt-4-vision-preview": .gpt4VisionPreview
            case "gpt-4": .gpt4
            case "gpt-4-0314": .gpt40314
            case "gpt-4-0613": .gpt40613
            case "gpt-4-32k": .gpt432K
            case "gpt-4-32k-0314": .gpt432K0314
            case "gpt-4-32k-0613": .gpt432K0613
            case "gpt-3.5-turbo": .gpt35Turbo
            case "gpt-3.5-turbo-16k": .gpt35TurbominusOne6k
            case "gpt-3.5-turbo-0301": .gpt35Turbo0301
            case "gpt-3.5-turbo-0613": .gpt35Turbo0613
            case "gpt-3.5-turbo-1106": .gpt35TurbominusOne106
            case "gpt-3.5-turbo-0125": .gpt35Turbo0125
            case "gpt-3.5-turbo-16k-0613": .gpt35TurbominusOne6k0613
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gpt6Astra: "gpt-6-astra"
        case .gpt62Astra: "gpt-6.2-astra"
        case .gpt63Astra: "gpt-6.3-astra"
        case .gpt61Sol: "gpt-6.1-sol"
        case .gpt62Sol: "gpt-6.2-sol"
        case .gpt61Terra: "gpt-6.1-terra"
        case .gpt6Sol: "gpt-6-sol"
        case .gpt6Luna: "gpt-6-luna"
        case .gpt56Sol: "gpt-5.6-sol"
        case .gpt56Terra: "gpt-5.6-terra"
        case .gpt56Luna: "gpt-5.6-luna"
        case .gpt55: "gpt-5.5"
        case .gpt5520260423: "gpt-5.5-2026-04-23"
        case .gpt54: "gpt-5.4"
        case .gpt54Mini: "gpt-5.4-mini"
        case .gpt54Nano: "gpt-5.4-nano"
        case .gpt54Mini202603MinusOne7: "gpt-5.4-mini-2026-03-17"
        case .gpt54Nano202603MinusOne7: "gpt-5.4-nano-2026-03-17"
        case .gpt53ChatLatest: "gpt-5.3-chat-latest"
        case .gpt52: "gpt-5.2"
        case .gpt522025MinusOne2minusOne1: "gpt-5.2-2025-12-11"
        case .gpt52ChatLatest: "gpt-5.2-chat-latest"
        case .gpt52Pro: "gpt-5.2-pro"
        case .gpt52Pro2025MinusOne2minusOne1: "gpt-5.2-pro-2025-12-11"
        case .gpt51: "gpt-5.1"
        case .gpt512025MinusOne1minusOne3: "gpt-5.1-2025-11-13"
        case .gpt51Codex: "gpt-5.1-codex"
        case .gpt51Mini: "gpt-5.1-mini"
        case .gpt51ChatLatest: "gpt-5.1-chat-latest"
        case .gpt5: "gpt-5"
        case .gpt5Mini: "gpt-5-mini"
        case .gpt5Nano: "gpt-5-nano"
        case .gpt520250807: "gpt-5-2025-08-07"
        case .gpt5Mini20250807: "gpt-5-mini-2025-08-07"
        case .gpt5Nano20250807: "gpt-5-nano-2025-08-07"
        case .gpt5ChatLatest: "gpt-5-chat-latest"
        case .gpt41: "gpt-4.1"
        case .gpt41Mini: "gpt-4.1-mini"
        case .gpt41Nano: "gpt-4.1-nano"
        case .gpt41202504MinusOne4: "gpt-4.1-2025-04-14"
        case .gpt41Mini202504MinusOne4: "gpt-4.1-mini-2025-04-14"
        case .gpt41Nano202504MinusOne4: "gpt-4.1-nano-2025-04-14"
        case .o4Mini: "o4-mini"
        case .o4Mini202504MinusOne6: "o4-mini-2025-04-16"
        case .o3: "o3"
        case .o3202504MinusOne6: "o3-2025-04-16"
        case .o3Mini: "o3-mini"
        case .o3Mini20250131: "o3-mini-2025-01-31"
        case .o1: "o1"
        case .o12024MinusOne2minusOne7: "o1-2024-12-17"
        case .o1Preview: "o1-preview"
        case .o1Preview202409MinusOne2: "o1-preview-2024-09-12"
        case .o1Mini: "o1-mini"
        case .o1Mini202409MinusOne2: "o1-mini-2024-09-12"
        case .gpt4O: "gpt-4o"
        case .gpt4O2024MinusOne120: "gpt-4o-2024-11-20"
        case .gpt4O20240806: "gpt-4o-2024-08-06"
        case .gpt4O202405MinusOne3: "gpt-4o-2024-05-13"
        case .gptAudioMini: "gpt-audio-mini"
        case .gptAudioMini2025MinusOne2minusOne5: "gpt-audio-mini-2025-12-15"
        case .gpt4OAudioPreview: "gpt-4o-audio-preview"
        case .gpt4OAudioPreview2024MinusOne001: "gpt-4o-audio-preview-2024-10-01"
        case .gpt4OAudioPreview2024MinusOne2minusOne7: "gpt-4o-audio-preview-2024-12-17"
        case .gpt4OAudioPreview20250603: "gpt-4o-audio-preview-2025-06-03"
        case .gpt4OMiniAudioPreview: "gpt-4o-mini-audio-preview"
        case .gpt4OMiniAudioPreview2024MinusOne2minusOne7: "gpt-4o-mini-audio-preview-2024-12-17"
        case .gpt4OSearchPreview: "gpt-4o-search-preview"
        case .gpt4OMiniSearchPreview: "gpt-4o-mini-search-preview"
        case .gpt4OSearchPreview202503MinusOne1: "gpt-4o-search-preview-2025-03-11"
        case .gpt4OMiniSearchPreview202503MinusOne1: "gpt-4o-mini-search-preview-2025-03-11"
        case .chatgpt4OLatest: "chatgpt-4o-latest"
        case .codexMiniLatest: "codex-mini-latest"
        case .gpt4OMini: "gpt-4o-mini"
        case .gpt4OMini202407MinusOne8: "gpt-4o-mini-2024-07-18"
        case .gpt4Turbo: "gpt-4-turbo"
        case .gpt4Turbo20240409: "gpt-4-turbo-2024-04-09"
        case .gpt40125Preview: "gpt-4-0125-preview"
        case .gpt4TurboPreview: "gpt-4-turbo-preview"
        case .gpt4MinusOne106Preview: "gpt-4-1106-preview"
        case .gpt4VisionPreview: "gpt-4-vision-preview"
        case .gpt4: "gpt-4"
        case .gpt40314: "gpt-4-0314"
        case .gpt40613: "gpt-4-0613"
        case .gpt432K: "gpt-4-32k"
        case .gpt432K0314: "gpt-4-32k-0314"
        case .gpt432K0613: "gpt-4-32k-0613"
        case .gpt35Turbo: "gpt-3.5-turbo"
        case .gpt35TurbominusOne6k: "gpt-3.5-turbo-16k"
        case .gpt35Turbo0301: "gpt-3.5-turbo-0301"
        case .gpt35Turbo0613: "gpt-3.5-turbo-0613"
        case .gpt35TurbominusOne106: "gpt-3.5-turbo-1106"
        case .gpt35Turbo0125: "gpt-3.5-turbo-0125"
        case .gpt35TurbominusOne6k0613: "gpt-3.5-turbo-16k-0613"
        case .other(let value): value
        }
    }
}

extension OpenAI.ModelIdsShared {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("gpt-6-astra"),
                        .string("gpt-6.2-astra"),
                        .string("gpt-6.3-astra"),
                        .string("gpt-6.1-sol"),
                        .string("gpt-6.2-sol"),
                        .string("gpt-6.1-terra"),
                        .string("gpt-6-sol"),
                        .string("gpt-6-luna"),
                        .string("gpt-5.6-sol"),
                        .string("gpt-5.6-terra"),
                        .string("gpt-5.6-luna"),
                        .string("gpt-5.5"),
                        .string("gpt-5.5-2026-04-23"),
                        .string("gpt-5.4"),
                        .string("gpt-5.4-mini"),
                        .string("gpt-5.4-nano"),
                        .string("gpt-5.4-mini-2026-03-17"),
                        .string("gpt-5.4-nano-2026-03-17"),
                        .string("gpt-5.3-chat-latest"),
                        .string("gpt-5.2"),
                        .string("gpt-5.2-2025-12-11"),
                        .string("gpt-5.2-chat-latest"),
                        .string("gpt-5.2-pro"),
                        .string("gpt-5.2-pro-2025-12-11"),
                        .string("gpt-5.1"),
                        .string("gpt-5.1-2025-11-13"),
                        .string("gpt-5.1-codex"),
                        .string("gpt-5.1-mini"),
                        .string("gpt-5.1-chat-latest"),
                        .string("gpt-5"),
                        .string("gpt-5-mini"),
                        .string("gpt-5-nano"),
                        .string("gpt-5-2025-08-07"),
                        .string("gpt-5-mini-2025-08-07"),
                        .string("gpt-5-nano-2025-08-07"),
                        .string("gpt-5-chat-latest"),
                        .string("gpt-4.1"),
                        .string("gpt-4.1-mini"),
                        .string("gpt-4.1-nano"),
                        .string("gpt-4.1-2025-04-14"),
                        .string("gpt-4.1-mini-2025-04-14"),
                        .string("gpt-4.1-nano-2025-04-14"),
                        .string("o4-mini"),
                        .string("o4-mini-2025-04-16"),
                        .string("o3"),
                        .string("o3-2025-04-16"),
                        .string("o3-mini"),
                        .string("o3-mini-2025-01-31"),
                        .string("o1"),
                        .string("o1-2024-12-17"),
                        .string("o1-preview"),
                        .string("o1-preview-2024-09-12"),
                        .string("o1-mini"),
                        .string("o1-mini-2024-09-12"),
                        .string("gpt-4o"),
                        .string("gpt-4o-2024-11-20"),
                        .string("gpt-4o-2024-08-06"),
                        .string("gpt-4o-2024-05-13"),
                        .string("gpt-audio-mini"),
                        .string("gpt-audio-mini-2025-12-15"),
                        .string("gpt-4o-audio-preview"),
                        .string("gpt-4o-audio-preview-2024-10-01"),
                        .string("gpt-4o-audio-preview-2024-12-17"),
                        .string("gpt-4o-audio-preview-2025-06-03"),
                        .string("gpt-4o-mini-audio-preview"),
                        .string("gpt-4o-mini-audio-preview-2024-12-17"),
                        .string("gpt-4o-search-preview"),
                        .string("gpt-4o-mini-search-preview"),
                        .string("gpt-4o-search-preview-2025-03-11"),
                        .string("gpt-4o-mini-search-preview-2025-03-11"),
                        .string("chatgpt-4o-latest"),
                        .string("codex-mini-latest"),
                        .string("gpt-4o-mini"),
                        .string("gpt-4o-mini-2024-07-18"),
                        .string("gpt-4-turbo"),
                        .string("gpt-4-turbo-2024-04-09"),
                        .string("gpt-4-0125-preview"),
                        .string("gpt-4-turbo-preview"),
                        .string("gpt-4-1106-preview"),
                        .string("gpt-4-vision-preview"),
                        .string("gpt-4"),
                        .string("gpt-4-0314"),
                        .string("gpt-4-0613"),
                        .string("gpt-4-32k"),
                        .string("gpt-4-32k-0314"),
                        .string("gpt-4-32k-0613"),
                        .string("gpt-3.5-turbo"),
                        .string("gpt-3.5-turbo-16k"),
                        .string("gpt-3.5-turbo-0301"),
                        .string("gpt-3.5-turbo-0613"),
                        .string("gpt-3.5-turbo-1106"),
                        .string("gpt-3.5-turbo-0125"),
                        .string("gpt-3.5-turbo-16k-0613"),
                    ].contains(json)
                {
                    return .choice(try OpenAI.ModelIdsShared.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.ModelIdsShared.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ModelIdsShared {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gpt6Astra
        case gpt62Astra
        case gpt63Astra
        case gpt61Sol
        case gpt62Sol
        case gpt61Terra
        case gpt6Sol
        case gpt6Luna
        case gpt56Sol
        case gpt56Terra
        case gpt56Luna
        case gpt55
        case gpt5520260423
        case gpt54
        case gpt54Mini
        case gpt54Nano
        case gpt54Mini202603MinusOne7
        case gpt54Nano202603MinusOne7
        case gpt53ChatLatest
        case gpt52
        case gpt522025MinusOne2minusOne1
        case gpt52ChatLatest
        case gpt52Pro
        case gpt52Pro2025MinusOne2minusOne1
        case gpt51
        case gpt512025MinusOne1minusOne3
        case gpt51Codex
        case gpt51Mini
        case gpt51ChatLatest
        case gpt5
        case gpt5Mini
        case gpt5Nano
        case gpt520250807
        case gpt5Mini20250807
        case gpt5Nano20250807
        case gpt5ChatLatest
        case gpt41
        case gpt41Mini
        case gpt41Nano
        case gpt41202504MinusOne4
        case gpt41Mini202504MinusOne4
        case gpt41Nano202504MinusOne4
        case o4Mini
        case o4Mini202504MinusOne6
        case o3
        case o3202504MinusOne6
        case o3Mini
        case o3Mini20250131
        case o1
        case o12024MinusOne2minusOne7
        case o1Preview
        case o1Preview202409MinusOne2
        case o1Mini
        case o1Mini202409MinusOne2
        case gpt4O
        case gpt4O2024MinusOne120
        case gpt4O20240806
        case gpt4O202405MinusOne3
        case gptAudioMini
        case gptAudioMini2025MinusOne2minusOne5
        case gpt4OAudioPreview
        case gpt4OAudioPreview2024MinusOne001
        case gpt4OAudioPreview2024MinusOne2minusOne7
        case gpt4OAudioPreview20250603
        case gpt4OMiniAudioPreview
        case gpt4OMiniAudioPreview2024MinusOne2minusOne7
        case gpt4OSearchPreview
        case gpt4OMiniSearchPreview
        case gpt4OSearchPreview202503MinusOne1
        case gpt4OMiniSearchPreview202503MinusOne1
        case chatgpt4OLatest
        case codexMiniLatest
        case gpt4OMini
        case gpt4OMini202407MinusOne8
        case gpt4Turbo
        case gpt4Turbo20240409
        case gpt40125Preview
        case gpt4TurboPreview
        case gpt4MinusOne106Preview
        case gpt4VisionPreview
        case gpt4
        case gpt40314
        case gpt40613
        case gpt432K
        case gpt432K0314
        case gpt432K0613
        case gpt35Turbo
        case gpt35TurbominusOne6k
        case gpt35Turbo0301
        case gpt35Turbo0613
        case gpt35TurbominusOne106
        case gpt35Turbo0125
        case gpt35TurbominusOne6k0613
        case other(String)
    }
}
