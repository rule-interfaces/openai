public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalJsonlRunDataSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalJsonlRunDataSource.TypeValue
        public var source: OpenAI.CreateEvalJsonlRunDataSource.Source

        public init(source: OpenAI.CreateEvalJsonlRunDataSource.Source) {
            self.source = source
            self.type = .jsonl
        }

        private init(type: OpenAI.CreateEvalJsonlRunDataSource.TypeValue, source: OpenAI.CreateEvalJsonlRunDataSource.Source) {
            self.type = type
            self.source = source
        }
    }
}

extension OpenAI.CreateEvalJsonlRunDataSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalJsonlRunDataSource.Source {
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

extension OpenAI.CreateEvalJsonlRunDataSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonl
    }
}

extension OpenAI.CreateEvalJsonlRunDataSource {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case evalJsonlFileContentSource(OpenAI.EvalJsonlFileContentSource)
        indirect case evalJsonlFileIdSource(OpenAI.EvalJsonlFileIdSource)
        case other(JSON)
    }
}
