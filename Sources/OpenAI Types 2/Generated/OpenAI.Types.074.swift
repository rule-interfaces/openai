public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct ToolChoiceMCPForm: Hashable, Sendable, Form.Coded {
        public let type: OpenAI.ToolChoiceMCPForm.TypeValue
        public var serverLabel: String
        public var name: String?

        public init(serverLabel: String, name: String? = nil) {
            self.serverLabel = serverLabel
            self.name = name
            self.type = .mcp
        }

        private init(type: OpenAI.ToolChoiceMCPForm.TypeValue, serverLabel: String, name: String?) {
            self.type = type
            self.serverLabel = serverLabel
            self.name = name
        }
    }
}

extension OpenAI.ToolChoiceMCPForm.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolChoiceMCPForm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mcp
    }
}
