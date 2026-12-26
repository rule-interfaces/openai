public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerTool.TypeValue

        public init() {
            self.type = .computer
        }

        private init(type: OpenAI.ComputerTool.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ComputerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computer
    }
}
