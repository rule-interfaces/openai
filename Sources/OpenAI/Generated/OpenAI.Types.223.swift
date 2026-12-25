public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearchRankingOptions: Hashable, Sendable, JSON.Coded {
        public var scoreThreshold: Double
        public var ranker: OpenAI.FileSearchRankingOptions.Ranker?

        public init(scoreThreshold: Double, ranker: OpenAI.FileSearchRankingOptions.Ranker? = nil) {
            self.scoreThreshold = scoreThreshold
            self.ranker = ranker
        }
    }
}

extension OpenAI.FileSearchRankingOptions {
    public enum Ranker: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case default20240821
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "default_2024_08_21": .default20240821
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .default20240821: "default_2024_08_21"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionObject: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?

        public init(name: String, description: String? = nil, parameters: JSON? = nil, strict: Bool? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionLanguage: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptTextUsageTokens: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var totalTokens: Int64
        public var inputTokenDetails: OpenAI.TranscriptTextUsageTokens.InputTokenDetails?

        public init(type: String, inputTokens: Int64, outputTokens: Int64, totalTokens: Int64, inputTokenDetails: OpenAI.TranscriptTextUsageTokens.InputTokenDetails? = nil) {
            self.type = type
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
            self.inputTokenDetails = inputTokenDetails
        }
    }
}

extension OpenAI.TranscriptTextUsageTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokenDetails: Hashable, Sendable, JSON.Coded {
        public var textTokens: Int64?
        public var audioTokens: Int64?

        public init(textTokens: Int64? = nil, audioTokens: Int64? = nil) {
            self.textTokens = textTokens
            self.audioTokens = audioTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptTextUsageDuration: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var seconds: Double

        public init(type: String, seconds: Double) {
            self.type = type
            self.seconds = seconds
        }
    }
}
