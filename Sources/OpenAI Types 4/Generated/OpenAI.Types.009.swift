public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.AssistantObject.Object
        public var createdAt: Int64
        public var model: String
        public var tools: [OpenAI.AssistantObject.Tools]
        public var name: String?
        public var description: String?
        public var instructions: String?
        public var toolResources: OpenAI.AssistantObject.ToolResources?
        public var metadata: [String: String]?
        public var temperature: Double?
        public var topP: Double?
        public var responseFormat: OpenAI.AssistantsApiResponseFormatOption?

        public init(
            id: String,
            createdAt: Int64,
            model: String,
            tools: [OpenAI.AssistantObject.Tools],
            name: String? = nil,
            description: String? = nil,
            instructions: String? = nil,
            toolResources: OpenAI.AssistantObject.ToolResources? = nil,
            metadata: [String: String]? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.model = model
            self.tools = tools
            self.name = name
            self.description = description
            self.instructions = instructions
            self.toolResources = toolResources
            self.metadata = metadata
            self.temperature = temperature
            self.topP = topP
            self.responseFormat = responseFormat
            self.object = .assistant
        }

        private init(
            id: String,
            object: OpenAI.AssistantObject.Object,
            createdAt: Int64,
            model: String,
            tools: [OpenAI.AssistantObject.Tools],
            name: String?,
            description: String?,
            instructions: String?,
            toolResources: OpenAI.AssistantObject.ToolResources?,
            metadata: [String: String]?,
            temperature: Double?,
            topP: Double?,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.model = model
            self.tools = tools
            self.name = name
            self.description = description
            self.instructions = instructions
            self.toolResources = toolResources
            self.metadata = metadata
            self.temperature = temperature
            self.topP = topP
            self.responseFormat = responseFormat
        }
    }
}

extension OpenAI.AssistantObject.Object {
    public var description: String { rawValue }
}

extension OpenAI.AssistantObject.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .assistantToolsFunction(try OpenAI.AssistantToolsFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .assistantToolsCode(try OpenAI.AssistantToolsCode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .assistantToolsFileSearch(try OpenAI.AssistantToolsFileSearch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .assistantToolsCode(let value): try OpenAI.AssistantToolsCode.coder.json(value)
                case .assistantToolsFileSearch(let value): try OpenAI.AssistantToolsFileSearch.coder.json(value)
                case .assistantToolsFunction(let value): try OpenAI.AssistantToolsFunction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.AssistantObject.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAI.AssistantObject.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?

        public init(vectorStoreIds: [String]? = nil) {
            self.vectorStoreIds = vectorStoreIds
        }
    }
}

extension OpenAI.AssistantObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenAI.AssistantObject {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearch(OpenAI.AssistantToolsFileSearch)
        indirect case assistantToolsFunction(OpenAI.AssistantToolsFunction)
        case other(JSON)
    }
}

extension OpenAI.AssistantObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAI.AssistantObject.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAI.AssistantObject.ToolResources.FileSearch?

        public init(codeInterpreter: OpenAI.AssistantObject.ToolResources.CodeInterpreter? = nil, fileSearch: OpenAI.AssistantObject.ToolResources.FileSearch? = nil) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
