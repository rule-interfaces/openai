public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReasoningInputTransformation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var action: String
        public var reason: OpenAI.BetaReasoningInputTransformation.Reason

        public init(type: String, id: String, action: String, reason: OpenAI.BetaReasoningInputTransformation.Reason) {
            self.type = type
            self.id = id
            self.action = action
            self.reason = reason
        }
    }
}

extension OpenAI.BetaReasoningInputTransformation {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case organizationMismatch
        case endUserMismatch
        case modelMismatch
        case prefixMismatch
        case turnBoundary
        case other(String)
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
        public var rawValue: String {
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
}
