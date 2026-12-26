public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TruncationObject: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.TruncationObject.TypeValue
        public var lastMessages: Int64?

        public init(type: OpenAI.TruncationObject.TypeValue, lastMessages: Int64? = nil) {
            self.type = type
            self.lastMessages = lastMessages
        }
    }
}

extension OpenAI.TruncationObject.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "last_messages": .lastMessages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .lastMessages: "last_messages"
        case .other(let value): value
        }
    }
}

extension OpenAI.TruncationObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case lastMessages
        case other(String)
    }
}
