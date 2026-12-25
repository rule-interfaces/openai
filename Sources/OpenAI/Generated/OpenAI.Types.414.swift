public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchCreateFileOperation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String
        public var diff: String

        public init(type: String, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchDeleteFileOperation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String

        public init(type: String, path: String) {
            self.type = type
            self.path = path
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchUpdateFileOperation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String
        public var diff: String

        public init(type: String, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension OpenAI {
    public enum EvalItemContent: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.EvalItemContentItem)
        indirect case list([OpenAI.EvalItemContentItem])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true { return .any(try OpenAI.EvalItemContentItem.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.EvalItemContentItem.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.EvalItemContentItem.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.EvalItemContentItem.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
