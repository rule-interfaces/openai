public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaLocalSkillParam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        public var path: String

        public init(name: String, description: String, path: String) {
            self.name = name
            self.description = description
            self.path = path
        }
    }
}
