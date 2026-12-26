public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgrammaticToolCallingParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaProgrammaticToolCallingParam.TypeValue

        public init() {
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.BetaProgrammaticToolCallingParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaProgrammaticToolCallingParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaProgrammaticToolCallingParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
