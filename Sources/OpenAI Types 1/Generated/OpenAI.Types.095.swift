public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaComputerTool.TypeValue

        public init() {
            self.type = .computer
        }

        private init(type: OpenAI.BetaComputerTool.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaComputerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaComputerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computer
    }
}
