import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimits: RateLimits.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAI.API.Organization.Projects.RateLimits.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectRateLimitListResponse
            func update(projectId: String, rateLimitId: String, _ request: OpenAI.API.Organization.Projects.RateLimits.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectRateLimit
        }
    }
}

extension OpenAI.API.Organization.Projects.RateLimits: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.RateLimits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "rate_limits"
        HTTP.Query.form(OpenAI.API.Organization.Projects.RateLimits.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Projects.RateLimits.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "rate_limits"
        \.rateLimitId
        HTTP.Body.json(OpenAI.API.Organization.Projects.RateLimits.Request.Update.self)
    }
}

extension OpenAI.API.Organization.Projects.RateLimits {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.RateLimits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.after = after
            self.before = before
        }
    }
}

extension OpenAI.API.Organization.Projects.RateLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("max_requests_per_1_minute")
        public var maxRequestsPer1Minute: Int64?
        @Named("max_tokens_per_1_minute")
        public var maxTokensPer1Minute: Int64?
        @Named("max_images_per_1_minute")
        public var maxImagesPer1Minute: Int64?
        @Named("max_audio_megabytes_per_1_minute")
        public var maxAudioMegabytesPer1Minute: Int64?
        @Named("max_requests_per_1_day")
        public var maxRequestsPer1Day: Int64?
        @Named("batch_1_day_max_input_tokens")
        public var batch1DayMaxInputTokens: Int64?

        public init(
            maxRequestsPer1Minute: Int64? = nil,
            maxTokensPer1Minute: Int64? = nil,
            maxImagesPer1Minute: Int64? = nil,
            maxAudioMegabytesPer1Minute: Int64? = nil,
            maxRequestsPer1Day: Int64? = nil,
            batch1DayMaxInputTokens: Int64? = nil
        ) {
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
            self.maxTokensPer1Minute = maxTokensPer1Minute
            self.maxImagesPer1Minute = maxImagesPer1Minute
            self.maxAudioMegabytesPer1Minute = maxAudioMegabytesPer1Minute
            self.maxRequestsPer1Day = maxRequestsPer1Day
            self.batch1DayMaxInputTokens = batch1DayMaxInputTokens
        }
    }
}
