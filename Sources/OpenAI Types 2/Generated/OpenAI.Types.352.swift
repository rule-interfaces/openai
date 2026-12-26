public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveComputerToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveComputerToolInputParam.TypeValue

        public init() {
            self.type = .computer
        }

        private init(type: OpenAI.LiveComputerToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveComputerToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveComputerToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computer
    }
}
