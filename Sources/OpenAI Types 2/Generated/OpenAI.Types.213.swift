public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct MCPToolFilterForm: Hashable, Sendable, Form.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}
