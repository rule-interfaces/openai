public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfterParam: Hashable, Sendable, JSON.Coded {
        public let anchor: OpenAI.ExpiresAfterParam.Anchor
        public var seconds: Int64

        public init(seconds: Int64) {
            self.seconds = seconds
            self.anchor = .createdAt
        }

        private init(anchor: OpenAI.ExpiresAfterParam.Anchor, seconds: Int64) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}

extension OpenAI.ExpiresAfterParam.Anchor {
    public var description: String { rawValue }
}

extension OpenAI.ExpiresAfterParam {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}
