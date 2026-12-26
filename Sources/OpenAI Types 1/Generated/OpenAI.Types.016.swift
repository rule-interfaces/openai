public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranslationResponseJson: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchFileExpirationAfter: Hashable, Sendable, JSON.Coded {
        public let anchor: OpenAI.BatchFileExpirationAfter.Anchor
        public var seconds: Int64

        public init(seconds: Int64) {
            self.seconds = seconds
            self.anchor = .createdAt
        }

        private init(anchor: OpenAI.BatchFileExpirationAfter.Anchor, seconds: Int64) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}

extension OpenAI.BatchFileExpirationAfter.Anchor {
    public var description: String { rawValue }
}

extension OpenAI.BatchFileExpirationAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}
