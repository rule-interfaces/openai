public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningIntegration: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FineTuningIntegration.TypeValue
        public var wandb: OpenAI.FineTuningIntegration.Wandb

        public init(wandb: OpenAI.FineTuningIntegration.Wandb) {
            self.wandb = wandb
            self.type = .wandb
        }

        private init(type: OpenAI.FineTuningIntegration.TypeValue, wandb: OpenAI.FineTuningIntegration.Wandb) {
            self.type = type
            self.wandb = wandb
        }
    }
}

extension OpenAI.FineTuningIntegration.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FineTuningIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wandb
    }
}

extension OpenAI.FineTuningIntegration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Wandb: Hashable, Sendable, JSON.Coded {
        public var project: String
        public var name: String?
        public var entity: String?
        public var tags: [String]?

        public init(project: String, name: String? = nil, entity: String? = nil, tags: [String]? = nil) {
            self.project = project
            self.name = name
            self.entity = entity
            self.tags = tags
        }
    }
}
