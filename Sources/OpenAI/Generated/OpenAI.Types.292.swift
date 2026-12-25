public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct C2PAProvenanceResult: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var outcome: OpenAI.C2PAProvenanceResult.Outcome
        public var validationState: OpenAI.C2PAProvenanceResult.ValidationState
        public var issuer: String?
        public var model: String?
        public var generatedAt: String?

        public init(
            type: String,
            outcome: OpenAI.C2PAProvenanceResult.Outcome,
            validationState: OpenAI.C2PAProvenanceResult.ValidationState,
            issuer: String? = nil,
            model: String? = nil,
            generatedAt: String? = nil
        ) {
            self.type = type
            self.outcome = outcome
            self.validationState = validationState
            self.issuer = issuer
            self.model = model
            self.generatedAt = generatedAt
        }
    }
}

extension OpenAI.C2PAProvenanceResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case detected
        case notDetected
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "detected": .detected
                case "not_detected": .notDetected
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .detected: "detected"
            case .notDetected: "not_detected"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.C2PAProvenanceResult {
    public enum ValidationState: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case trusted
        case valid
        case invalid
        case notPresent
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "trusted": .trusted
                case "valid": .valid
                case "invalid": .invalid
                case "not_present": .notPresent
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .trusted: "trusted"
            case .valid: "valid"
            case .invalid: "invalid"
            case .notPresent: "not_present"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SynthIDProvenanceResult: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var outcome: OpenAI.SynthIDProvenanceResult.Outcome
        public var model: String?
        public var generatedAt: String?

        public init(type: String, outcome: OpenAI.SynthIDProvenanceResult.Outcome, model: String? = nil, generatedAt: String? = nil) {
            self.type = type
            self.outcome = outcome
            self.model = model
            self.generatedAt = generatedAt
        }
    }
}

extension OpenAI.SynthIDProvenanceResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case detected
        case notDetected
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "detected": .detected
                case "not_detected": .notDetected
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .detected: "detected"
            case .notDetected: "not_detected"
            case .other(let value): value
            }
        }
    }
}
