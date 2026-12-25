public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerFileCitationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var startIndex: Int64
        public var endIndex: Int64
        public var containerId: String
        public var fileId: String
        public var filename: String

        public init(type: String, startIndex: Int64, endIndex: Int64, containerId: String, fileId: String, filename: String) {
            self.type = type
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.containerId = containerId
            self.fileId = fileId
            self.filename = filename
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchOutputNamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var tools: [OpenAI.BetaToolSearchOutputNamespaceToolParam.Tools]

        public init(type: String, name: String, description: String, tools: [OpenAI.BetaToolSearchOutputNamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension OpenAI.BetaToolSearchOutputNamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case betaToolSearchOutputFunctionToolParam(OpenAI.BetaToolSearchOutputFunctionToolParam)
        indirect case betaCustomToolParam(OpenAI.BetaCustomToolParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .betaToolSearchOutputFunctionToolParam(try OpenAI.BetaToolSearchOutputFunctionToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .betaCustomToolParam(try OpenAI.BetaCustomToolParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaToolSearchOutputFunctionToolParam(let value): try OpenAI.BetaToolSearchOutputFunctionToolParam.coder.json(value)
                    case .betaCustomToolParam(let value): try OpenAI.BetaCustomToolParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
