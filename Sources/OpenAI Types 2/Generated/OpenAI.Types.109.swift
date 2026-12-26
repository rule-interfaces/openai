public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgrammaticToolCallingParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ProgrammaticToolCallingParam.TypeValue

        public init() {
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.ProgrammaticToolCallingParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ProgrammaticToolCallingParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ProgrammaticToolCallingParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
