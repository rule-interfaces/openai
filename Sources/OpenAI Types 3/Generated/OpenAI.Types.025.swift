public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineSkillParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InlineSkillParam.TypeValue
        public var name: String
        public var description: String
        public var source: OpenAI.InlineSkillSourceParam

        public init(name: String, description: String, source: OpenAI.InlineSkillSourceParam) {
            self.name = name
            self.description = description
            self.source = source
            self.type = .inline
        }

        private init(type: OpenAI.InlineSkillParam.TypeValue, name: String, description: String, source: OpenAI.InlineSkillSourceParam) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension OpenAI.InlineSkillParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InlineSkillParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
