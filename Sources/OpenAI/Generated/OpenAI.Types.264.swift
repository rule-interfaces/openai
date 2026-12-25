public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningIntegration: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var wandb: OpenAI.FineTuningIntegration.Wandb

        public init(type: String, wandb: OpenAI.FineTuningIntegration.Wandb) {
            self.type = type
            self.wandb = wandb
        }
    }
}

extension OpenAI.FineTuningIntegration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Wandb: Hashable, Sendable, JSON.Coded {
        public var project: String
        public var name: String?
        public var entity: String?
        public var tags: [String]?

        public init(project: String, name: String? = nil, entity: String? = nil, tags: [String]? = nil) {
            self.project = project
            self.name = name
            self.entity = entity
            self.tags = tags
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SvgReasoningParam: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.SvgReasoningParam.Effort?

        public init(effort: OpenAI.SvgReasoningParam.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.SvgReasoningParam {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "minimal": .minimal
                case "low": .low
                case "medium": .medium
                case "high": .high
                case "xhigh": .xhigh
                case "max": .max
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .minimal: "minimal"
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .xhigh: "xhigh"
            case .max: "max"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var b64Json: String?
        public var encryptedEditState: String?
        public var url: String?
        public var revisedPrompt: String?

        public init(b64Json: String? = nil, encryptedEditState: String? = nil, url: String? = nil, revisedPrompt: String? = nil) {
            self.b64Json = b64Json
            self.encryptedEditState = encryptedEditState
            self.url = url
            self.revisedPrompt = revisedPrompt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var totalTokens: Int64
        public var outputTokens: Int64
        public var inputTokensDetails: OpenAI.ImageGenInputUsageDetails
        public var outputTokensDetails: OpenAI.ImageGenOutputTokensDetails?

        public init(inputTokens: Int64, totalTokens: Int64, outputTokens: Int64, inputTokensDetails: OpenAI.ImageGenInputUsageDetails, outputTokensDetails: OpenAI.ImageGenOutputTokensDetails? = nil) {
            self.inputTokens = inputTokens
            self.totalTokens = totalTokens
            self.outputTokens = outputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokensDetails = outputTokensDetails
        }
    }
}
