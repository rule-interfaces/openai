public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockedStatus: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LockedStatus.TypeValue
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
            self.type = .locked
        }

        private init(type: OpenAI.LockedStatus.TypeValue, reason: String?) {
            self.type = type
            self.reason = reason
        }
    }
}

extension OpenAI.LockedStatus.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LockedStatus {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case locked
    }
}
