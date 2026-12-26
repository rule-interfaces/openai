public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveStatus: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ActiveStatus.TypeValue

        public init() {
            self.type = .active
        }

        private init(type: OpenAI.ActiveStatus.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ActiveStatus.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ActiveStatus {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}
