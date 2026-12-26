public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTextFormatParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomTextFormatParam.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenAI.CustomTextFormatParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.CustomTextFormatParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomTextFormatParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
