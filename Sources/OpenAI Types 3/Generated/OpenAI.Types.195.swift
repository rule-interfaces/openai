public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalEnvironmentParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LocalEnvironmentParam.TypeValue
        public var skills: [OpenAI.LocalSkillParam]?

        public init(skills: [OpenAI.LocalSkillParam]? = nil) {
            self.skills = skills
            self.type = .local
        }

        private init(type: OpenAI.LocalEnvironmentParam.TypeValue, skills: [OpenAI.LocalSkillParam]?) {
            self.type = type
            self.skills = skills
        }
    }
}

extension OpenAI.LocalEnvironmentParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LocalEnvironmentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case local
    }
}
