public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningInputTransformation: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ReasoningInputTransformation.TypeValue
        public var id: String
        public let action: OpenAI.ReasoningInputTransformation.Action
        public var reason: OpenAI.ReasoningInputTransformation.Reason

        public init(id: String, reason: OpenAI.ReasoningInputTransformation.Reason) {
            self.id = id
            self.reason = reason
            self.type = .reasoning
            self.action = .removed
        }

        private init(type: OpenAI.ReasoningInputTransformation.TypeValue, id: String, action: OpenAI.ReasoningInputTransformation.Action, reason: OpenAI.ReasoningInputTransformation.Reason) {
            self.type = type
            self.id = id
            self.action = action
            self.reason = reason
        }
    }
}

extension OpenAI.ReasoningInputTransformation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ReasoningInputTransformation.Action {
    public var description: String { rawValue }
}

extension OpenAI.ReasoningInputTransformation.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization_mismatch": .organizationMismatch
            case "end_user_mismatch": .endUserMismatch
            case "model_mismatch": .modelMismatch
            case "prefix_mismatch": .prefixMismatch
            case "turn_boundary": .turnBoundary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organizationMismatch: "organization_mismatch"
        case .endUserMismatch: "end_user_mismatch"
        case .modelMismatch: "model_mismatch"
        case .prefixMismatch: "prefix_mismatch"
        case .turnBoundary: "turn_boundary"
        case .other(let value): value
        }
    }
}

extension OpenAI.ReasoningInputTransformation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}

extension OpenAI.ReasoningInputTransformation {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removed
    }
}

extension OpenAI.ReasoningInputTransformation {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organizationMismatch
        case endUserMismatch
        case modelMismatch
        case prefixMismatch
        case turnBoundary
        case other(String)
    }
}
