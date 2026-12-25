public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMediaSessionForkParams: Hashable, Sendable, JSON.Coded {
        public var store: Bool?
        public var delegation: OpenAI.LiveResponsesDelegationUpdateParam?
        public var client: OpenAI.LiveClientConfigParam?

        public init(store: Bool? = nil, delegation: OpenAI.LiveResponsesDelegationUpdateParam? = nil, client: OpenAI.LiveClientConfigParam? = nil) {
            self.store = store
            self.delegation = delegation
            self.client = client
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveCreateResponse: Hashable, Sendable, JSON.Coded {
        public var session: OpenAI.LiveCreateResponse.Session
        public var transport: OpenAI.LiveWebRTCTransport

        public init(session: OpenAI.LiveCreateResponse.Session, transport: OpenAI.LiveWebRTCTransport) {
            self.session = session
            self.transport = transport
        }
    }
}

extension OpenAI.LiveCreateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModelsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.Model]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.Model], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct Model: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var created: Int64
        public var object: String
        public var ownedBy: String
        public var shutdownDate: String?

        public init(id: String, created: Int64, object: String, ownedBy: String, shutdownDate: String? = nil) {
            self.id = id
            self.created = created
            self.object = object
            self.ownedBy = ownedBy
            self.shutdownDate = shutdownDate
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteModelResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public var object: String

        public init(id: String, deleted: Bool, object: String) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}
