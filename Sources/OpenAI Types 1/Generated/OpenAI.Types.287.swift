public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedSkillResourceSkillReference: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedSkillResourceSkillReference.TypeValue
        public var skillId: String
        public var version: String
        public var name: String
        public var description: String

        public init(skillId: String, version: String, name: String, description: String) {
            self.skillId = skillId
            self.version = version
            self.name = name
            self.description = description
            self.type = .skillReference
        }

        private init(type: OpenAI.HostedSkillResourceSkillReference.TypeValue, skillId: String, version: String, name: String, description: String) {
            self.type = type
            self.skillId = skillId
            self.version = version
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI.HostedSkillResourceSkillReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedSkillResourceSkillReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillReference = "skill_reference"
    }
}
