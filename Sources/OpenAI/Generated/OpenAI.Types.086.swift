import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectModelPermissions: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var mode: OpenAI.ProjectModelPermissions.Mode
        public var modelIds: [String]

        public init(object: String, mode: OpenAI.ProjectModelPermissions.Mode, modelIds: [String]) {
            self.object = object
            self.mode = mode
            self.modelIds = modelIds
        }
    }
}

extension OpenAI.ProjectModelPermissions {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case allowList
        case denyList
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "allow_list": .allowList
                case "deny_list": .denyList
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .allowList: "allow_list"
            case .denyList: "deny_list"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectModelPermissionsDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool

        public init(object: String, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRateLimitListResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ProjectRateLimit]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ProjectRateLimit], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRateLimit: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var model: String
        @Named("max_requests_per_1_minute")
        public var maxRequestsPer1Minute: Int64
        @Named("max_tokens_per_1_minute")
        public var maxTokensPer1Minute: Int64
        @Named("max_images_per_1_minute")
        public var maxImagesPer1Minute: Int64?
        @Named("max_audio_megabytes_per_1_minute")
        public var maxAudioMegabytesPer1Minute: Int64?
        @Named("max_requests_per_1_day")
        public var maxRequestsPer1Day: Int64?
        @Named("batch_1_day_max_input_tokens")
        public var batch1DayMaxInputTokens: Int64?

        public init(
            object: String,
            id: String,
            model: String,
            maxRequestsPer1Minute: Int64,
            maxTokensPer1Minute: Int64,
            maxImagesPer1Minute: Int64? = nil,
            maxAudioMegabytesPer1Minute: Int64? = nil,
            maxRequestsPer1Day: Int64? = nil,
            batch1DayMaxInputTokens: Int64? = nil
        ) {
            self.object = object
            self.id = id
            self.model = model
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
            self.maxTokensPer1Minute = maxTokensPer1Minute
            self.maxImagesPer1Minute = maxImagesPer1Minute
            self.maxAudioMegabytesPer1Minute = maxAudioMegabytesPer1Minute
            self.maxRequestsPer1Day = maxRequestsPer1Day
            self.batch1DayMaxInputTokens = batch1DayMaxInputTokens
        }
    }
}
