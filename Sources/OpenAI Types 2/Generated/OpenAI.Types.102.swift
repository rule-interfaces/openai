public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionExpirationParam: Hashable, Sendable, JSON.Coded {
        public let anchor: OpenAI.SessionExpirationParam.Anchor
        public var minutes: Int64

        public init(minutes: Int64) {
            self.minutes = minutes
            self.anchor = .lastActiveAt
        }

        private init(anchor: OpenAI.SessionExpirationParam.Anchor, minutes: Int64) {
            self.anchor = anchor
            self.minutes = minutes
        }
    }
}

extension OpenAI.SessionExpirationParam.Anchor {
    public var description: String { rawValue }
}

extension OpenAI.SessionExpirationParam {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lastActiveAt = "last_active_at"
    }
}
