public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSpecificProgrammaticToolCallingParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaSpecificProgrammaticToolCallingParam.TypeValue

        public init() {
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.BetaSpecificProgrammaticToolCallingParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaSpecificProgrammaticToolCallingParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaSpecificProgrammaticToolCallingParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
