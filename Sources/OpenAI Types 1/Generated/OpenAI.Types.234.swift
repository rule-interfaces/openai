public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DirectToolCallCallerParam.TypeValue

        public init() {
            self.type = .direct
        }

        private init(type: OpenAI.DirectToolCallCallerParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.DirectToolCallCallerParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DirectToolCallCallerParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case direct
    }
}
