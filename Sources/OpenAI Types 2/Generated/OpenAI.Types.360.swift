public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificComputerParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificComputerParam.TypeValue

        public init() {
            self.type = .computer
        }

        private init(type: OpenAI.LiveSpecificComputerParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificComputerParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificComputerParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computer
    }
}
