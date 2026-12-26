public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct C2PAProvenanceResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.C2PAProvenanceResult.TypeValue
        public var outcome: OpenAI.C2PAProvenanceResult.Outcome
        public var validationState: OpenAI.C2PAProvenanceResult.ValidationState
        public var issuer: String?
        public var model: String?
        public var generatedAt: String?

        public init(
            outcome: OpenAI.C2PAProvenanceResult.Outcome,
            validationState: OpenAI.C2PAProvenanceResult.ValidationState,
            issuer: String? = nil,
            model: String? = nil,
            generatedAt: String? = nil
        ) {
            self.outcome = outcome
            self.validationState = validationState
            self.issuer = issuer
            self.model = model
            self.generatedAt = generatedAt
            self.type = .c2pa
        }

        private init(
            type: OpenAI.C2PAProvenanceResult.TypeValue,
            outcome: OpenAI.C2PAProvenanceResult.Outcome,
            validationState: OpenAI.C2PAProvenanceResult.ValidationState,
            issuer: String?,
            model: String?,
            generatedAt: String?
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

extension OpenAI.C2PAProvenanceResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.C2PAProvenanceResult.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "detected": .detected
            case "not_detected": .notDetected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .detected: "detected"
        case .notDetected: "not_detected"
        case .other(let value): value
        }
    }
}

extension OpenAI.C2PAProvenanceResult.ValidationState {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trusted: "trusted"
        case .valid: "valid"
        case .invalid: "invalid"
        case .notPresent: "not_present"
        case .other(let value): value
        }
    }
}

extension OpenAI.C2PAProvenanceResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case c2pa
    }
}

extension OpenAI.C2PAProvenanceResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case detected
        case notDetected
        case other(String)
    }
}

extension OpenAI.C2PAProvenanceResult {
    public enum ValidationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trusted
        case valid
        case invalid
        case notPresent
        case other(String)
    }
}
