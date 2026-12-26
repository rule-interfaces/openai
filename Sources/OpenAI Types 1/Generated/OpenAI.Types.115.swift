public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolChoiceMCP: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolChoiceMCP.TypeValue
        public var serverLabel: String
        public var name: String?

        public init(serverLabel: String, name: String? = nil) {
            self.serverLabel = serverLabel
            self.name = name
            self.type = .mcp
        }

        private init(type: OpenAI.BetaToolChoiceMCP.TypeValue, serverLabel: String, name: String?) {
            self.type = type
            self.serverLabel = serverLabel
            self.name = name
        }
    }
}

extension OpenAI.BetaToolChoiceMCP.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolChoiceMCP {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}
