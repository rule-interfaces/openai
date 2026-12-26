public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SynthIDProvenanceResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SynthIDProvenanceResult.TypeValue
        public var outcome: OpenAI.SynthIDProvenanceResult.Outcome
        public var model: String?
        public var generatedAt: String?

        public init(outcome: OpenAI.SynthIDProvenanceResult.Outcome, model: String? = nil, generatedAt: String? = nil) {
            self.outcome = outcome
            self.model = model
            self.generatedAt = generatedAt
            self.type = .synthid
        }

        private init(type: OpenAI.SynthIDProvenanceResult.TypeValue, outcome: OpenAI.SynthIDProvenanceResult.Outcome, model: String?, generatedAt: String?) {
            self.type = type
            self.outcome = outcome
            self.model = model
            self.generatedAt = generatedAt
        }
    }
}

extension OpenAI.SynthIDProvenanceResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SynthIDProvenanceResult.Outcome {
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

extension OpenAI.SynthIDProvenanceResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case synthid
    }
}

extension OpenAI.SynthIDProvenanceResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case detected
        case notDetected
        case other(String)
    }
}
