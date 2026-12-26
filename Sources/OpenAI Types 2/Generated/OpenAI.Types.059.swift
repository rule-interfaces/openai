public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationParam: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var expression: String

        public init(attribute: String, expression: String) {
            self.attribute = attribute
            self.expression = expression
        }
    }
}
