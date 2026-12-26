public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAIContracts3.FineTuning.Alpha.Graders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ValidateGraderResponse
        }
    }
}

extension OpenAIContracts3.FineTuning.Alpha.Graders.Validate: HTTP.Interface {}

extension OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fine_tuning/alpha/graders/validate"
        HTTP.Body.json(OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request.Create.self)
    }
}

extension OpenAIContracts3.FineTuning.Alpha.Graders.Validate {
    public enum Request {}
}

extension OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var grader: OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request.Create.Grader

        public init(grader: OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request.Create.Grader) {
            self.grader = grader
        }
    }
}

extension OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request.Create.Grader {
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

extension OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request.Create {
    public enum Grader: Hashable, Sendable, JSON.Coded {
        indirect case graderStringCheck(OpenAI.GraderStringCheck)
        indirect case graderTextSimilarity(OpenAI.GraderTextSimilarity)
        indirect case graderPython(OpenAI.GraderPython)
        indirect case graderScoreModel(OpenAI.GraderScoreModel)
        indirect case graderMulti(OpenAI.GraderMulti)
        case other(JSON)
    }
}
