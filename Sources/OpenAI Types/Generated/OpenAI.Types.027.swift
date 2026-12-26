public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderMulti: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.GraderMulti.TypeValue
        public var name: String
        public var graders: [String: OpenAI.GraderMulti.Graders]
        public var calculateOutput: String

        public init(name: String, graders: [String: OpenAI.GraderMulti.Graders], calculateOutput: String) {
            self.name = name
            self.graders = graders
            self.calculateOutput = calculateOutput
            self.type = .multi
        }

        private init(type: OpenAI.GraderMulti.TypeValue, name: String, graders: [String: OpenAI.GraderMulti.Graders], calculateOutput: String) {
            self.type = type
            self.name = name
            self.graders = graders
            self.calculateOutput = calculateOutput
        }
    }
}

extension OpenAI.GraderMulti.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.GraderMulti.Graders {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("label_model") { return .graderLabelModel(try OpenAI.GraderLabelModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string_check") { return .graderStringCheck(try OpenAI.GraderStringCheck.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_similarity") { return .graderTextSimilarity(try OpenAI.GraderTextSimilarity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score_model") { return .graderScoreModel(try OpenAI.GraderScoreModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("python") { return .graderPython(try OpenAI.GraderPython.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .graderStringCheck(let value): try OpenAI.GraderStringCheck.coder.json(value)
                case .graderTextSimilarity(let value): try OpenAI.GraderTextSimilarity.coder.json(value)
                case .graderPython(let value): try OpenAI.GraderPython.coder.json(value)
                case .graderScoreModel(let value): try OpenAI.GraderScoreModel.coder.json(value)
                case .graderLabelModel(let value): try OpenAI.GraderLabelModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.GraderMulti {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multi
    }
}

extension OpenAI.GraderMulti {
    public enum Graders: Hashable, Sendable, JSON.Coded {
        indirect case graderStringCheck(OpenAI.GraderStringCheck)
        indirect case graderTextSimilarity(OpenAI.GraderTextSimilarity)
        indirect case graderPython(OpenAI.GraderPython)
        indirect case graderScoreModel(OpenAI.GraderScoreModel)
        indirect case graderLabelModel(OpenAI.GraderLabelModel)
        case other(JSON)
    }
}
