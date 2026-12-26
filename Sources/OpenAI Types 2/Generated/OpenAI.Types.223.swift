public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SafetyCaseNotice: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.SafetyCaseNotice.TypeValue

        public init(type: OpenAI.SafetyCaseNotice.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.SafetyCaseNotice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "warning": .warning
            case "deactivation": .deactivation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warning: "warning"
        case .deactivation: "deactivation"
        case .other(let value): value
        }
    }
}

extension OpenAI.SafetyCaseNotice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warning
        case deactivation
        case other(String)
    }
}
