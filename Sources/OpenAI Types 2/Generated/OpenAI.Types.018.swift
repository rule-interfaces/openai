public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SkillReferenceParam.TypeValue
        public var skillId: String
        public var version: String?

        public init(skillId: String, version: String? = nil) {
            self.skillId = skillId
            self.version = version
            self.type = .skillReference
        }

        private init(type: OpenAI.SkillReferenceParam.TypeValue, skillId: String, version: String?) {
            self.type = type
            self.skillId = skillId
            self.version = version
        }
    }
}

extension OpenAI.SkillReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SkillReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillReference = "skill_reference"
    }
}
