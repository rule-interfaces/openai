public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSIPTrunkAuth: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSIPTrunkAuth.TypeValue
        public var username: String
        public var password: String

        public init(username: String, password: String) {
            self.username = username
            self.password = password
            self.type = .digest
        }

        private init(type: OpenAI.LiveSIPTrunkAuth.TypeValue, username: String, password: String) {
            self.type = type
            self.username = username
            self.password = password
        }
    }
}

extension OpenAI.LiveSIPTrunkAuth.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSIPTrunkAuth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case digest
    }
}
