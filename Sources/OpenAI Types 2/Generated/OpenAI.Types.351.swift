public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveProgrammaticToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveProgrammaticToolInputParam.TypeValue

        public init() {
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.LiveProgrammaticToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveProgrammaticToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveProgrammaticToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
