public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeOutputLogsObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var logs: String

        public init(type: String, logs: String) {
            self.type = type
            self.logs = logs
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeOutputImageObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var image: OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.Image

        public init(type: String, image: OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.Image) {
            self.type = type
            self.image = image
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsCodeOutputImageObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFileSearchRankingOptionsObject: Hashable, Sendable, JSON.Coded {
        public var ranker: OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject.Ranker
        public var scoreThreshold: Double

        public init(ranker: OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject.Ranker, scoreThreshold: Double) {
            self.ranker = ranker
            self.scoreThreshold = scoreThreshold
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject {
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
