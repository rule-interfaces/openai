public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaModelIdsResponses: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.BetaModelIdsShared)
        indirect case choice(OpenAI.BetaModelIdsResponses.Choice)
        case other(JSON)
    }
}

extension OpenAI.BetaModelIdsResponses.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "o1-pro": .o1Pro
            case "o1-pro-2025-03-19": .o1Pro202503MinusOne9
            case "o3-pro": .o3Pro
            case "o3-pro-2025-06-10": .o3Pro202506MinusOne0
            case "o3-deep-research": .o3DeepResearch
            case "o3-deep-research-2025-06-26": .o3DeepResearch20250626
            case "o4-mini-deep-research": .o4MiniDeepResearch
            case "o4-mini-deep-research-2025-06-26": .o4MiniDeepResearch20250626
            case "computer-use-preview": .computerUsePreview
            case "computer-use-preview-2025-03-11": .computerUsePreview202503MinusOne1
            case "gpt-5.5-pro": .gpt55Pro
            case "gpt-5.5-pro-2026-04-23": .gpt55Pro20260423
            case "gpt-5-codex": .gpt5Codex
            case "gpt-5-pro": .gpt5Pro
            case "gpt-5-pro-2025-10-06": .gpt5Pro2025MinusOne006
            case "gpt-5.1-codex-max": .gpt51CodexMax
            case "gpt-daybreak-blue-latest": .gptDaybreakBlueLatest
            case "gpt-daybreak-red-latest": .gptDaybreakRedLatest
            case "gpt-5.6-cyber": .gpt56Cyber
            case "gpt-6-cyber": .gpt6Cyber
            case "gpt-6.2-cyber": .gpt62Cyber
            case "gpt-rosalind-research": .gptRosalindResearch
            case "gpt-6-rosalind": .gpt6Rosalind
            case "gpt-6.2-astra-law": .gpt62AstraLaw
            case "gpt-6.3-astra-law": .gpt63AstraLaw
            case "gpt-6-astra-healthcare": .gpt6AstraHealthcare
            case "gpt-6.1-sol-healthcare": .gpt61SolHealthcare
            case "gpt-6.2-astra-healthcare": .gpt62AstraHealthcare
            case "gpt-6.2-sol-healthcare": .gpt62SolHealthcare
            case "gpt-6.3-astra-healthcare": .gpt63AstraHealthcare
            case "gpt-6.1-terra-healthcare": .gpt61TerraHealthcare
            case "gpt-6-luna-healthcare": .gpt6LunaHealthcare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .o1Pro: "o1-pro"
        case .o1Pro202503MinusOne9: "o1-pro-2025-03-19"
        case .o3Pro: "o3-pro"
        case .o3Pro202506MinusOne0: "o3-pro-2025-06-10"
        case .o3DeepResearch: "o3-deep-research"
        case .o3DeepResearch20250626: "o3-deep-research-2025-06-26"
        case .o4MiniDeepResearch: "o4-mini-deep-research"
        case .o4MiniDeepResearch20250626: "o4-mini-deep-research-2025-06-26"
        case .computerUsePreview: "computer-use-preview"
        case .computerUsePreview202503MinusOne1: "computer-use-preview-2025-03-11"
        case .gpt55Pro: "gpt-5.5-pro"
        case .gpt55Pro20260423: "gpt-5.5-pro-2026-04-23"
        case .gpt5Codex: "gpt-5-codex"
        case .gpt5Pro: "gpt-5-pro"
        case .gpt5Pro2025MinusOne006: "gpt-5-pro-2025-10-06"
        case .gpt51CodexMax: "gpt-5.1-codex-max"
        case .gptDaybreakBlueLatest: "gpt-daybreak-blue-latest"
        case .gptDaybreakRedLatest: "gpt-daybreak-red-latest"
        case .gpt56Cyber: "gpt-5.6-cyber"
        case .gpt6Cyber: "gpt-6-cyber"
        case .gpt62Cyber: "gpt-6.2-cyber"
        case .gptRosalindResearch: "gpt-rosalind-research"
        case .gpt6Rosalind: "gpt-6-rosalind"
        case .gpt62AstraLaw: "gpt-6.2-astra-law"
        case .gpt63AstraLaw: "gpt-6.3-astra-law"
        case .gpt6AstraHealthcare: "gpt-6-astra-healthcare"
        case .gpt61SolHealthcare: "gpt-6.1-sol-healthcare"
        case .gpt62AstraHealthcare: "gpt-6.2-astra-healthcare"
        case .gpt62SolHealthcare: "gpt-6.2-sol-healthcare"
        case .gpt63AstraHealthcare: "gpt-6.3-astra-healthcare"
        case .gpt61TerraHealthcare: "gpt-6.1-terra-healthcare"
        case .gpt6LunaHealthcare: "gpt-6-luna-healthcare"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaModelIdsResponses {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try OpenAI.BetaModelIdsShared.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("o1-pro"),
                        .string("o1-pro-2025-03-19"),
                        .string("o3-pro"),
                        .string("o3-pro-2025-06-10"),
                        .string("o3-deep-research"),
                        .string("o3-deep-research-2025-06-26"),
                        .string("o4-mini-deep-research"),
                        .string("o4-mini-deep-research-2025-06-26"),
                        .string("computer-use-preview"),
                        .string("computer-use-preview-2025-03-11"),
                        .string("gpt-5.5-pro"),
                        .string("gpt-5.5-pro-2026-04-23"),
                        .string("gpt-5-codex"),
                        .string("gpt-5-pro"),
                        .string("gpt-5-pro-2025-10-06"),
                        .string("gpt-5.1-codex-max"),
                        .string("gpt-daybreak-blue-latest"),
                        .string("gpt-daybreak-red-latest"),
                        .string("gpt-5.6-cyber"),
                        .string("gpt-6-cyber"),
                        .string("gpt-6.2-cyber"),
                        .string("gpt-rosalind-research"),
                        .string("gpt-6-rosalind"),
                        .string("gpt-6.2-astra-law"),
                        .string("gpt-6.3-astra-law"),
                        .string("gpt-6-astra-healthcare"),
                        .string("gpt-6.1-sol-healthcare"),
                        .string("gpt-6.2-astra-healthcare"),
                        .string("gpt-6.2-sol-healthcare"),
                        .string("gpt-6.3-astra-healthcare"),
                        .string("gpt-6.1-terra-healthcare"),
                        .string("gpt-6-luna-healthcare"),
                    ].contains(json)
                {
                    return .choice(try OpenAI.BetaModelIdsResponses.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAI.BetaModelIdsShared.coder.json(value)
                case .choice(let value): try OpenAI.BetaModelIdsResponses.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaModelIdsResponses {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case o1Pro
        case o1Pro202503MinusOne9
        case o3Pro
        case o3Pro202506MinusOne0
        case o3DeepResearch
        case o3DeepResearch20250626
        case o4MiniDeepResearch
        case o4MiniDeepResearch20250626
        case computerUsePreview
        case computerUsePreview202503MinusOne1
        case gpt55Pro
        case gpt55Pro20260423
        case gpt5Codex
        case gpt5Pro
        case gpt5Pro2025MinusOne006
        case gpt51CodexMax
        case gptDaybreakBlueLatest
        case gptDaybreakRedLatest
        case gpt56Cyber
        case gpt6Cyber
        case gpt62Cyber
        case gptRosalindResearch
        case gpt6Rosalind
        case gpt62AstraLaw
        case gpt63AstraLaw
        case gpt6AstraHealthcare
        case gpt61SolHealthcare
        case gpt62AstraHealthcare
        case gpt62SolHealthcare
        case gpt63AstraHealthcare
        case gpt61TerraHealthcare
        case gpt6LunaHealthcare
        case other(String)
    }
}
