public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSIPTrunkAuth: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var username: String
        public var password: String

        public init(type: String, username: String, password: String) {
            self.type = type
            self.username = username
            self.password = password
        }
    }
}
