public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SafetyAlertResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.SafetyAlertResource.Object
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
            self.createdAt = createdAt
            self.requestId = requestId
            self.responseId = responseId
            self.model = model
            self.requestPaused = requestPaused
            self.errorType = errorType
            self.reason = reason
            self.detailedExplanation = detailedExplanation
            self.object = .safetyAlert
        }

        private init(
            id: String,
            object: OpenAI.SafetyAlertResource.Object,
            createdAt: Int64,
            requestId: String,
            responseId: String,
            model: String,
            requestPaused: Bool,
            errorType: OpenAI.SafetyAlertResource.ErrorType,
            reason: String?,
            detailedExplanation: String?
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

extension OpenAI.SafetyAlertResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SafetyAlertResource.ErrorType {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .potentiallyUnintendedDataTransfer: "potentially_unintended_data_transfer"
        case .potentiallyUnintendedDataAccess: "potentially_unintended_data_access"
        case .potentiallyUnintendedDestructiveActivity: "potentially_unintended_destructive_activity"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension OpenAI.SafetyAlertResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case safetyAlert = "safety.alert"
    }
}

extension OpenAI.SafetyAlertResource {
    public enum ErrorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case potentiallyUnintendedDataTransfer
        case potentiallyUnintendedDataAccess
        case potentiallyUnintendedDestructiveActivity
        case other
        case otherValue(String)
    }
}
