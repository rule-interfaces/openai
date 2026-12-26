public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderLabelModel: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalGraderLabelModel.TypeValue
        public var name: String
        public var model: String
        public var input: [OpenAI.EvalItem]
        public var labels: [String]
        public var passingLabels: [String]

        public init(name: String, model: String, input: [OpenAI.EvalItem], labels: [String], passingLabels: [String]) {
            self.name = name
            self.model = model
            self.input = input
            self.labels = labels
            self.passingLabels = passingLabels
            self.type = .labelModel
        }

        private init(type: OpenAI.EvalGraderLabelModel.TypeValue, name: String, model: String, input: [OpenAI.EvalItem], labels: [String], passingLabels: [String]) {
            self.type = type
            self.name = name
            self.model = model
            self.input = input
            self.labels = labels
            self.passingLabels = passingLabels
        }
    }
}

extension OpenAI.EvalGraderLabelModel.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalGraderLabelModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case labelModel = "label_model"
    }
}
