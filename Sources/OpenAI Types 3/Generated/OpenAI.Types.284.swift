public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaDragParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaDragParam.TypeValue
        public var path: [OpenAI.BetaCoordParam]
        public var keys: [String]?

        public init(path: [OpenAI.BetaCoordParam], keys: [String]? = nil) {
            self.path = path
            self.keys = keys
            self.type = .drag
        }

        private init(type: OpenAI.BetaDragParam.TypeValue, path: [OpenAI.BetaCoordParam], keys: [String]?) {
            self.type = type
            self.path = path
            self.keys = keys
        }
    }
}

extension OpenAI.BetaDragParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaDragParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case drag
    }
}
