public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectToolCallCaller: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DirectToolCallCaller.TypeValue

        public init() {
            self.type = .direct
        }

        private init(type: OpenAI.DirectToolCallCaller.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.DirectToolCallCaller.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DirectToolCallCaller {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case direct
    }
}
