public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateGraderResponse: Hashable, Sendable, JSON.Coded {
        public var grader: OpenAI.ValidateGraderResponse.Grader?

        public init(grader: OpenAI.ValidateGraderResponse.Grader? = nil) {
            self.grader = grader
        }
    }
}

extension OpenAI.ValidateGraderResponse {
    public enum Grader: Hashable, Sendable, JSON.Coded {
        indirect case graderStringCheck(OpenAI.GraderStringCheck)
        indirect case graderTextSimilarity(OpenAI.GraderTextSimilarity)
        indirect case graderPython(OpenAI.GraderPython)
        indirect case graderScoreModel(OpenAI.GraderScoreModel)
        indirect case graderMulti(OpenAI.GraderMulti)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("string_check") { return .graderStringCheck(try OpenAI.GraderStringCheck.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text_similarity") { return .graderTextSimilarity(try OpenAI.GraderTextSimilarity.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("score_model") { return .graderScoreModel(try OpenAI.GraderScoreModel.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("multi") { return .graderMulti(try OpenAI.GraderMulti.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("python") { return .graderPython(try OpenAI.GraderPython.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .graderStringCheck(let value): try OpenAI.GraderStringCheck.coder.json(value)
                    case .graderTextSimilarity(let value): try OpenAI.GraderTextSimilarity.coder.json(value)
                    case .graderPython(let value): try OpenAI.GraderPython.coder.json(value)
                    case .graderScoreModel(let value): try OpenAI.GraderScoreModel.coder.json(value)
                    case .graderMulti(let value): try OpenAI.GraderMulti.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFineTuningCheckpointPermissionResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.FineTuningCheckpointPermission]
        public var object: String
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.FineTuningCheckpointPermission], object: String, hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.object = object
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFineTuningCheckpointPermissionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}
