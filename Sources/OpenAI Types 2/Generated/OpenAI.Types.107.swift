public import Form
public import OpenAI_Types_1

extension OpenAI {
    public indirect enum VaultStatusFilterParamIndexedForm: Hashable, Sendable, Form.Coded {
        case choice(OpenAI.VaultStatusFilterParamIndexedForm.Choice)
        case list([OpenAI.VaultStatusFilterParamIndexedForm.List])
    }
}

extension OpenAI.VaultStatusFilterParamIndexedForm.Choice {
    public var description: String { rawValue }
}

extension OpenAI.VaultStatusFilterParamIndexedForm.List {
    public var description: String { rawValue }
}

extension OpenAI.VaultStatusFilterParamIndexedForm {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(OpenAI.VaultStatusFilterParamIndexedForm.Choice.fields, node) { return .choice(value) }
                if let value = OpenAI.read(Form.Array(OpenAI.VaultStatusFilterParamIndexedForm.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try OpenAI.VaultStatusFilterParamIndexedForm.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Array(OpenAI.VaultStatusFilterParamIndexedForm.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAI.VaultStatusFilterParamIndexedForm {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension OpenAI.VaultStatusFilterParamIndexedForm {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}
