public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneMethod: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.FineTuneMethod.TypeValue
        public var supervised: OpenAI.FineTuneSupervisedMethod?
        public var dpo: OpenAI.FineTuneDPOMethod?
        public var reinforcement: OpenAI.FineTuneReinforcementMethod?

        public init(
            type: OpenAI.FineTuneMethod.TypeValue,
            supervised: OpenAI.FineTuneSupervisedMethod? = nil,
            dpo: OpenAI.FineTuneDPOMethod? = nil,
            reinforcement: OpenAI.FineTuneReinforcementMethod? = nil
        ) {
            self.type = type
            self.supervised = supervised
            self.dpo = dpo
            self.reinforcement = reinforcement
        }
    }
}

extension OpenAI.FineTuneMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "supervised": .supervised
            case "dpo": .dpo
            case "reinforcement": .reinforcement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .supervised: "supervised"
        case .dpo: "dpo"
        case .reinforcement: "reinforcement"
        case .other(let value): value
        }
    }
}

extension OpenAI.FineTuneMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case supervised
        case dpo
        case reinforcement
        case other(String)
    }
}
