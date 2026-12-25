public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchImageResult: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String
        public var sourceWebsiteUrl: String
        public var thumbnailUrl: String?
        public var caption: String?
        public var imageWidth: Int64?
        public var imageHeight: Int64?
        public var thumbnailWidth: Int64?
        public var thumbnailHeight: Int64?

        public init(
            type: String,
            imageUrl: String,
            sourceWebsiteUrl: String,
            thumbnailUrl: String? = nil,
            caption: String? = nil,
            imageWidth: Int64? = nil,
            imageHeight: Int64? = nil,
            thumbnailWidth: Int64? = nil,
            thumbnailHeight: Int64? = nil
        ) {
            self.type = type
            self.imageUrl = imageUrl
            self.sourceWebsiteUrl = sourceWebsiteUrl
            self.thumbnailUrl = thumbnailUrl
            self.caption = caption
            self.imageWidth = imageWidth
            self.imageHeight = imageHeight
            self.thumbnailWidth = thumbnailWidth
            self.thumbnailHeight = thumbnailHeight
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectToolCallCaller: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramToolCallCaller: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callerId: String

        public init(type: String, callerId: String) {
            self.type = type
            self.callerId = callerId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchOutputNamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var tools: [OpenAI.ToolSearchOutputNamespaceToolParam.Tools]

        public init(type: String, name: String, description: String, tools: [OpenAI.ToolSearchOutputNamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension OpenAI.ToolSearchOutputNamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case toolSearchOutputFunctionToolParam(OpenAI.ToolSearchOutputFunctionToolParam)
        indirect case customToolParam(OpenAI.CustomToolParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .toolSearchOutputFunctionToolParam(try OpenAI.ToolSearchOutputFunctionToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .customToolParam(try OpenAI.CustomToolParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .toolSearchOutputFunctionToolParam(let value): try OpenAI.ToolSearchOutputFunctionToolParam.coder.json(value)
                    case .customToolParam(let value): try OpenAI.CustomToolParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
