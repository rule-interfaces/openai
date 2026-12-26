public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.ThreadObject.Object
        public var createdAt: Int64
        public var toolResources: OpenAI.ThreadObject.ToolResources?
        public var metadata: [String: String]?

        public init(id: String, createdAt: Int64, toolResources: OpenAI.ThreadObject.ToolResources? = nil, metadata: [String: String]? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.toolResources = toolResources
            self.metadata = metadata
            self.object = .thread
        }

        private init(id: String, object: OpenAI.ThreadObject.Object, createdAt: Int64, toolResources: OpenAI.ThreadObject.ToolResources?, metadata: [String: String]?) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}

extension OpenAI.ThreadObject.Object {
    public var description: String { rawValue }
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
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thread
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
