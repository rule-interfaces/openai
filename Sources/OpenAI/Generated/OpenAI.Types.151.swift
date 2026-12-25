public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryStoreSessionList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.SessionResource]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.SessionResource], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryStoreList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.HistoryStoreResource]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.HistoryStoreResource], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryStoreResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var name: String?
        public var metadata: [String: String]?

        public init(id: String, createdAt: Int64, name: String? = nil, metadata: [String: String]? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedHistoryStoreResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryNoteList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.MemoryNoteMetadataResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.MemoryNoteMetadataResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct MemoryNoteResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var path: String
        public var content: String
        public var revision: Int64
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(id: String, path: String, content: String, revision: Int64, createdAt: Int64, updatedAt: Int64) {
            self.id = id
            self.path = path
            self.content = content
            self.revision = revision
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedMemoryResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
        }
    }
}
