public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFineTuningJobCheckpointsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.FineTuningJobCheckpoint]
        public var object: String
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.FineTuningJobCheckpoint], object: String, hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.object = object
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFineTuningJobEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.FineTuningJobEvent]
        public var object: String
        public var hasMore: Bool

        public init(data: [OpenAI.FineTuningJobEvent], object: String, hasMore: Bool) {
            self.data = data
            self.object = object
            self.hasMore = hasMore
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPaginatedFineTuningJobsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.FineTuningJob]
        public var hasMore: Bool
        public var object: String

        public init(data: [OpenAI.FineTuningJob], hasMore: Bool, object: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneMethod: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.FineTuneMethod.TypeValue
        public var supervised: OpenAI.FineTuneSupervisedMethod?
        public var dpo: OpenAI.FineTuneDPOMethod?
        public var reinforcement: OpenAI.FineTuneReinforcementMethod?

        public init(
            type: OpenAI.FineTuneMethod.TypeValue,
            supervised: OpenAI.FineTuneSupervisedMethod? = nil,
            dpo: OpenAI.FineTuneDPOMethod? = nil,
            reinforcement: OpenAI.FineTuneReinforcementMethod? = nil
        ) {
            self.type = type
            self.supervised = supervised
            self.dpo = dpo
            self.reinforcement = reinforcement
        }
    }
}

extension OpenAI.FineTuneMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case supervised
        case dpo
        case reinforcement
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "supervised": .supervised
                case "dpo": .dpo
                case "reinforcement": .reinforcement
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .supervised: "supervised"
            case .dpo: "dpo"
            case .reinforcement: "reinforcement"
            case .other(let value): value
            }
        }
    }
}
