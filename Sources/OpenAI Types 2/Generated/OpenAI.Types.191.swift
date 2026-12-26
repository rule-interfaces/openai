public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveClientDelegationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveClientDelegationParam.TypeValue
        public var acknowledgementDelayMs: Int64?

        public init(acknowledgementDelayMs: Int64? = nil) {
            self.acknowledgementDelayMs = acknowledgementDelayMs
            self.type = .client
        }

        private init(type: OpenAI.LiveClientDelegationParam.TypeValue, acknowledgementDelayMs: Int64?) {
            self.type = type
            self.acknowledgementDelayMs = acknowledgementDelayMs
        }
    }
}

extension OpenAI.LiveClientDelegationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveClientDelegationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}
