public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClosedStatus: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ClosedStatus.TypeValue
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
            self.type = .closed
        }

        private init(type: OpenAI.ClosedStatus.TypeValue, reason: String?) {
            self.type = type
            self.reason = reason
        }
    }
}

extension OpenAI.ClosedStatus.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ClosedStatus {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case closed
    }
}
