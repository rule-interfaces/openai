public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.EvalRun]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.EvalRun], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalJsonlRunDataSource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var source: OpenAI.CreateEvalJsonlRunDataSource.Source

        public init(type: String, source: OpenAI.CreateEvalJsonlRunDataSource.Source) {
            self.type = type
            self.source = source
        }
    }
}

extension OpenAI.CreateEvalJsonlRunDataSource {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case evalJsonlFileContentSource(OpenAI.EvalJsonlFileContentSource)
        indirect case evalJsonlFileIdSource(OpenAI.EvalJsonlFileIdSource)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("file_content") { return .evalJsonlFileContentSource(try OpenAI.EvalJsonlFileContentSource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("file_id") { return .evalJsonlFileIdSource(try OpenAI.EvalJsonlFileIdSource.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .evalJsonlFileContentSource(let value): try OpenAI.EvalJsonlFileContentSource.coder.json(value)
                    case .evalJsonlFileIdSource(let value): try OpenAI.EvalJsonlFileIdSource.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
