public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionTurnErrorResource: Hashable, Sendable, JSON.Coded {
        public var code: OpenAI.SessionTurnErrorResource.Code
        public var message: String

        public init(code: OpenAI.SessionTurnErrorResource.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.SessionTurnErrorResource {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case contextLengthExceeded
        case maxOutputTokens
        case sessionBudgetExceeded
        case usageLimitExceeded
        case apiKeySpendLimitExceeded
        case projectSpendLimitExceeded
        case organizationSpendLimitExceeded
        case organizationUsageLimitExceeded
        case billingNotActive
        case creditBalanceExhausted
        case rateLimitExceeded
        case flexUnavailable
        case serverOverloaded
        case cyberPolicy
        case misalignmentPolicyViolation
        case audioInputUnavailable
        case connectionFailed
        case serverError
        case authenticationError
        case invalidRequest
        case resourceNotFound
        case sandboxError
        case executorVersionIncompatible
        case activeTurnNotSteerable
        case requestTimeout
        case internalError
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "context_length_exceeded": .contextLengthExceeded
                case "max_output_tokens": .maxOutputTokens
                case "session_budget_exceeded": .sessionBudgetExceeded
                case "usage_limit_exceeded": .usageLimitExceeded
                case "api_key_spend_limit_exceeded": .apiKeySpendLimitExceeded
                case "project_spend_limit_exceeded": .projectSpendLimitExceeded
                case "organization_spend_limit_exceeded": .organizationSpendLimitExceeded
                case "organization_usage_limit_exceeded": .organizationUsageLimitExceeded
                case "billing_not_active": .billingNotActive
                case "credit_balance_exhausted": .creditBalanceExhausted
                case "rate_limit_exceeded": .rateLimitExceeded
                case "flex_unavailable": .flexUnavailable
                case "server_overloaded": .serverOverloaded
                case "cyber_policy": .cyberPolicy
                case "misalignment_policy_violation": .misalignmentPolicyViolation
                case "audio_input_unavailable": .audioInputUnavailable
                case "connection_failed": .connectionFailed
                case "server_error": .serverError
                case "authentication_error": .authenticationError
                case "invalid_request": .invalidRequest
                case "resource_not_found": .resourceNotFound
                case "sandbox_error": .sandboxError
                case "executor_version_incompatible": .executorVersionIncompatible
                case "active_turn_not_steerable": .activeTurnNotSteerable
                case "request_timeout": .requestTimeout
                case "internal_error": .internalError
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .contextLengthExceeded: "context_length_exceeded"
            case .maxOutputTokens: "max_output_tokens"
            case .sessionBudgetExceeded: "session_budget_exceeded"
            case .usageLimitExceeded: "usage_limit_exceeded"
            case .apiKeySpendLimitExceeded: "api_key_spend_limit_exceeded"
            case .projectSpendLimitExceeded: "project_spend_limit_exceeded"
            case .organizationSpendLimitExceeded: "organization_spend_limit_exceeded"
            case .organizationUsageLimitExceeded: "organization_usage_limit_exceeded"
            case .billingNotActive: "billing_not_active"
            case .creditBalanceExhausted: "credit_balance_exhausted"
            case .rateLimitExceeded: "rate_limit_exceeded"
            case .flexUnavailable: "flex_unavailable"
            case .serverOverloaded: "server_overloaded"
            case .cyberPolicy: "cyber_policy"
            case .misalignmentPolicyViolation: "misalignment_policy_violation"
            case .audioInputUnavailable: "audio_input_unavailable"
            case .connectionFailed: "connection_failed"
            case .serverError: "server_error"
            case .authenticationError: "authentication_error"
            case .invalidRequest: "invalid_request"
            case .resourceNotFound: "resource_not_found"
            case .sandboxError: "sandbox_error"
            case .executorVersionIncompatible: "executor_version_incompatible"
            case .activeTurnNotSteerable: "active_turn_not_steerable"
            case .requestTimeout: "request_timeout"
            case .internalError: "internal_error"
            case .other(let value): value
            }
        }
    }
}
