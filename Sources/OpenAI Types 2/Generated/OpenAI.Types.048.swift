public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProjectAccessProgramsParam: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.UpdateProjectAccessProgramsParam.Cyber?

        public init(cyber: OpenAI.UpdateProjectAccessProgramsParam.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.UpdateProjectAccessProgramsParam.Cyber {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "daybreak_blue": .daybreakBlue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .daybreakBlue: "daybreak_blue"
        case .other(let value): value
        }
    }
}

extension OpenAI.UpdateProjectAccessProgramsParam {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case daybreakBlue
        case other(String)
    }
}
