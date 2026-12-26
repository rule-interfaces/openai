public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInlineSkillParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInlineSkillParam.TypeValue
        public var name: String
        public var description: String
        public var source: OpenAI.BetaInlineSkillSourceParam

        public init(name: String, description: String, source: OpenAI.BetaInlineSkillSourceParam) {
            self.name = name
            self.description = description
            self.source = source
            self.type = .inline
        }

        private init(type: OpenAI.BetaInlineSkillParam.TypeValue, name: String, description: String, source: OpenAI.BetaInlineSkillSourceParam) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension OpenAI.BetaInlineSkillParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInlineSkillParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
