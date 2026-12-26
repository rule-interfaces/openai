public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAccessProgramsParam: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.BetaAccessProgramsParam.Cyber?

        public init(cyber: OpenAI.BetaAccessProgramsParam.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.BetaAccessProgramsParam.Cyber {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "daybreak_blue": .daybreakBlue
            case "daybreak_red": .daybreakRed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .daybreakBlue: "daybreak_blue"
        case .daybreakRed: "daybreak_red"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaAccessProgramsParam {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case daybreakBlue
        case daybreakRed
        case other(String)
    }
}
