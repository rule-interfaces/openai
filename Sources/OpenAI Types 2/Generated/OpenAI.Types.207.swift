public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicProjectAccessPrograms: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.PublicProjectAccessPrograms.Cyber

        public init(cyber: OpenAI.PublicProjectAccessPrograms.Cyber) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.PublicProjectAccessPrograms.Cyber {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "daybreak_blue": .daybreakBlue
            case "daybreak_red": .daybreakRed
            case "organization_managed": .organizationManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .daybreakBlue: "daybreak_blue"
        case .daybreakRed: "daybreak_red"
        case .organizationManaged: "organization_managed"
        case .other(let value): value
        }
    }
}

extension OpenAI.PublicProjectAccessPrograms {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case daybreakBlue
        case daybreakRed
        case organizationManaged
        case other(String)
    }
}
