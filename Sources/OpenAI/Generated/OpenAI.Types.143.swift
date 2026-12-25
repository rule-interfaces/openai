import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfterParam: Hashable, Sendable, JSON.Coded {
        public var anchor: String
        public var seconds: Int64

        public init(anchor: String, seconds: Int64) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitsParam: Hashable, Sendable, JSON.Coded {
        @Named("max_requests_per_1_minute")
        public var maxRequestsPer1Minute: Int64?

        public init(maxRequestsPer1Minute: Int64? = nil) {
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatkitConfigurationParam: Hashable, Sendable, JSON.Coded {
        public var automaticThreadTitling: OpenAI.AutomaticThreadTitlingParam?
        public var fileUpload: OpenAI.FileUploadParam?
        public var history: OpenAI.HistoryParam?

        public init(automaticThreadTitling: OpenAI.AutomaticThreadTitlingParam? = nil, fileUpload: OpenAI.FileUploadParam? = nil, history: OpenAI.HistoryParam? = nil) {
            self.automaticThreadTitling = automaticThreadTitling
            self.fileUpload = fileUpload
            self.history = history
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadItemListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ThreadItem]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ThreadItem], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct ThreadResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var status: OpenAI.ThreadResource.Status
        public var user: String
        public var title: String?

        public init(id: String, object: String, createdAt: Int64, status: OpenAI.ThreadResource.Status, user: String, title: String? = nil) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.status = status
            self.user = user
            self.title = title
        }
    }
}

extension OpenAI.ThreadResource {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case activeStatus(OpenAI.ActiveStatus)
        indirect case lockedStatus(OpenAI.LockedStatus)
        indirect case closedStatus(OpenAI.ClosedStatus)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("active") { return .activeStatus(try OpenAI.ActiveStatus.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("locked") { return .lockedStatus(try OpenAI.LockedStatus.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("closed") { return .closedStatus(try OpenAI.ClosedStatus.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .activeStatus(let value): try OpenAI.ActiveStatus.coder.json(value)
                    case .lockedStatus(let value): try OpenAI.LockedStatus.coder.json(value)
                    case .closedStatus(let value): try OpenAI.ClosedStatus.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
