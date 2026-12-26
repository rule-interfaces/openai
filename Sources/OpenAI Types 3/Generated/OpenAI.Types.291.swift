public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveLocalEnvironmentParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveLocalEnvironmentParam.TypeValue
        public var skills: [OpenAI.LiveLocalSkillParam]?

        public init(skills: [OpenAI.LiveLocalSkillParam]? = nil) {
            self.skills = skills
            self.type = .local
        }

        private init(type: OpenAI.LiveLocalEnvironmentParam.TypeValue, skills: [OpenAI.LiveLocalSkillParam]?) {
            self.type = type
            self.skills = skills
        }
    }
}

extension OpenAI.LiveLocalEnvironmentParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveLocalEnvironmentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case local
    }
}
