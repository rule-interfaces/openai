public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificProgrammaticToolCallingParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificProgrammaticToolCallingParam.TypeValue

        public init() {
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.LiveSpecificProgrammaticToolCallingParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificProgrammaticToolCallingParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificProgrammaticToolCallingParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
