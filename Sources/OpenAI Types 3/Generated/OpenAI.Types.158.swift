public import JSON
public import JSON_Macros
public import OpenAI_Types_1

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
