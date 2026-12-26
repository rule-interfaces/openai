import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRateLimit: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectRateLimit.Object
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
            id: String,
            model: String,
            maxRequestsPer1Minute: Int64,
            maxTokensPer1Minute: Int64,
            maxImagesPer1Minute: Int64? = nil,
            maxAudioMegabytesPer1Minute: Int64? = nil,
            maxRequestsPer1Day: Int64? = nil,
            batch1DayMaxInputTokens: Int64? = nil
        ) {
            self.id = id
            self.model = model
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
            self.maxTokensPer1Minute = maxTokensPer1Minute
            self.maxImagesPer1Minute = maxImagesPer1Minute
            self.maxAudioMegabytesPer1Minute = maxAudioMegabytesPer1Minute
            self.maxRequestsPer1Day = maxRequestsPer1Day
            self.batch1DayMaxInputTokens = batch1DayMaxInputTokens
            self.object = .projectRateLimit
        }

        private init(
            object: OpenAI.ProjectRateLimit.Object,
            id: String,
            model: String,
            maxRequestsPer1Minute: Int64,
            maxTokensPer1Minute: Int64,
            maxImagesPer1Minute: Int64?,
            maxAudioMegabytesPer1Minute: Int64?,
            maxRequestsPer1Day: Int64?,
            batch1DayMaxInputTokens: Int64?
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

extension OpenAI.ProjectRateLimit.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectRateLimit {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectRateLimit = "project.rate_limit"
    }
}
