public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WaitParam.TypeValue

        public init() {
            self.type = .wait
        }

        private init(type: OpenAI.WaitParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.WaitParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WaitParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wait
    }
}
