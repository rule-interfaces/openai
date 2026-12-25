public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SafetyAlertResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var requestId: String
        public var responseId: String
        public var model: String
        public var requestPaused: Bool
        public var errorType: OpenAI.SafetyAlertResource.ErrorType
        public var reason: String?
        public var detailedExplanation: String?

        public init(
            id: String,
            object: String,
            createdAt: Int64,
            requestId: String,
            responseId: String,
            model: String,
            requestPaused: Bool,
            errorType: OpenAI.SafetyAlertResource.ErrorType,
            reason: String? = nil,
            detailedExplanation: String? = nil
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.requestId = requestId
            self.responseId = responseId
            self.model = model
            self.requestPaused = requestPaused
            self.errorType = errorType
            self.reason = reason
            self.detailedExplanation = detailedExplanation
        }
    }
}

extension OpenAI.SafetyAlertResource {
    public enum ErrorType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case potentiallyUnintendedDataTransfer
        case potentiallyUnintendedDataAccess
        case potentiallyUnintendedDestructiveActivity
        case other
        case otherValue(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "potentially_unintended_data_transfer": .potentiallyUnintendedDataTransfer
                case "potentially_unintended_data_access": .potentiallyUnintendedDataAccess
                case "potentially_unintended_destructive_activity": .potentiallyUnintendedDestructiveActivity
                case "other": .other
                default: .otherValue(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .potentiallyUnintendedDataTransfer: "potentially_unintended_data_transfer"
            case .potentiallyUnintendedDataAccess: "potentially_unintended_data_access"
            case .potentiallyUnintendedDestructiveActivity: "potentially_unintended_destructive_activity"
            case .other: "other"
            case .otherValue(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvenanceResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var createdAt: Int64
        public var results: [OpenAI.ProvenanceResource.Results]

        public init(object: String, createdAt: Int64, results: [OpenAI.ProvenanceResource.Results]) {
            self.object = object
            self.createdAt = createdAt
            self.results = results
        }
    }
}

extension OpenAI.ProvenanceResource {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case c2PAProvenanceResult(OpenAI.C2PAProvenanceResult)
        indirect case synthIDProvenanceResult(OpenAI.SynthIDProvenanceResult)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("c2pa") { return .c2PAProvenanceResult(try OpenAI.C2PAProvenanceResult.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("synthid") { return .synthIDProvenanceResult(try OpenAI.SynthIDProvenanceResult.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .c2PAProvenanceResult(let value): try OpenAI.C2PAProvenanceResult.coder.json(value)
                    case .synthIDProvenanceResult(let value): try OpenAI.SynthIDProvenanceResult.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
