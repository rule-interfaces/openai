public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMessageResponse: Hashable, Sendable, JSON.Coded {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var toolResources: OpenAI.ThreadObject.ToolResources?
        public var metadata: [String: String]?

        public init(id: String, object: String, createdAt: Int64, toolResources: OpenAI.ThreadObject.ToolResources? = nil, metadata: [String: String]? = nil) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}

extension OpenAI.ThreadObject.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAI.ThreadObject.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?

        public init(vectorStoreIds: [String]? = nil) {
            self.vectorStoreIds = vectorStoreIds
        }
    }
}

extension OpenAI.ThreadObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAI.ThreadObject.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAI.ThreadObject.ToolResources.FileSearch?

        public init(codeInterpreter: OpenAI.ThreadObject.ToolResources.CodeInterpreter? = nil, fileSearch: OpenAI.ThreadObject.ToolResources.FileSearch? = nil) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteThreadResponse: Hashable, Sendable, JSON.Coded {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileExpirationAfter: Hashable, Sendable, JSON.Coded {
        public var anchor: String
        public var seconds: Int64

        public init(anchor: String, seconds: Int64) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}
