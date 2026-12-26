public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveLocalSkillParam: Hashable, Sendable, JSON.Coded {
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
