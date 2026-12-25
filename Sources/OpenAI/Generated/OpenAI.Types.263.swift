public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneSupervisedMethod: Hashable, Sendable, JSON.Coded {
        public var hyperparameters: OpenAI.FineTuneSupervisedHyperparameters?

        public init(hyperparameters: OpenAI.FineTuneSupervisedHyperparameters? = nil) {
            self.hyperparameters = hyperparameters
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneDPOMethod: Hashable, Sendable, JSON.Coded {
        public var hyperparameters: OpenAI.FineTuneDPOHyperparameters?

        public init(hyperparameters: OpenAI.FineTuneDPOHyperparameters? = nil) {
            self.hyperparameters = hyperparameters
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneReinforcementMethod: Hashable, Sendable, JSON.Coded {
        public var grader: OpenAI.FineTuneReinforcementMethod.Grader
        public var hyperparameters: OpenAI.FineTuneReinforcementHyperparameters?

        public init(grader: OpenAI.FineTuneReinforcementMethod.Grader, hyperparameters: OpenAI.FineTuneReinforcementHyperparameters? = nil) {
            self.grader = grader
            self.hyperparameters = hyperparameters
        }
    }
}

extension OpenAI.FineTuneReinforcementMethod {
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
