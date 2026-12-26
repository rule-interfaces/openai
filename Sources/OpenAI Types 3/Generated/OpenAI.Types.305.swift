public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInlineSkillParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveInlineSkillParam.TypeValue
        public var name: String
        public var description: String
        public var source: OpenAI.LiveInlineSkillSourceParam

        public init(name: String, description: String, source: OpenAI.LiveInlineSkillSourceParam) {
            self.name = name
            self.description = description
            self.source = source
            self.type = .inline
        }

        private init(type: OpenAI.LiveInlineSkillParam.TypeValue, name: String, description: String, source: OpenAI.LiveInlineSkillSourceParam) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension OpenAI.LiveInlineSkillParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveInlineSkillParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
