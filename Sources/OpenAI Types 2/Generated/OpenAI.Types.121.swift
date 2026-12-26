public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpecificProgrammaticToolCallingParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SpecificProgrammaticToolCallingParam.TypeValue

        public init() {
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.SpecificProgrammaticToolCallingParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.SpecificProgrammaticToolCallingParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SpecificProgrammaticToolCallingParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
