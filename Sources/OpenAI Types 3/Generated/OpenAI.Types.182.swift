public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaLocalEnvironmentParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaLocalEnvironmentParam.TypeValue
        public var skills: [OpenAI.BetaLocalSkillParam]?

        public init(skills: [OpenAI.BetaLocalSkillParam]? = nil) {
            self.skills = skills
            self.type = .local
        }

        private init(type: OpenAI.BetaLocalEnvironmentParam.TypeValue, skills: [OpenAI.BetaLocalSkillParam]?) {
            self.type = type
            self.skills = skills
        }
    }
}

extension OpenAI.BetaLocalEnvironmentParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaLocalEnvironmentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case local
    }
}
