public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveCustomToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveCustomToolInputParam.TypeValue

        public init() {
            self.type = .custom
        }

        private init(type: OpenAI.LiveCustomToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveCustomToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveCustomToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
