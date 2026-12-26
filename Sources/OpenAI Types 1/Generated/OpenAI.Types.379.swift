public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentSkillResourceSkillReference: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentEnvironmentSkillResourceSkillReference.TypeValue
        public var skillId: String
        public var version: String?

        public init(skillId: String, version: String? = nil) {
            self.skillId = skillId
            self.version = version
            self.type = .skillReference
        }

        private init(type: OpenAI.AgentEnvironmentSkillResourceSkillReference.TypeValue, skillId: String, version: String?) {
            self.type = type
            self.skillId = skillId
            self.version = version
        }
    }
}

extension OpenAI.AgentEnvironmentSkillResourceSkillReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentEnvironmentSkillResourceSkillReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillReference = "skill_reference"
    }
}
