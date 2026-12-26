public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum ApplyPatchOperationParam: Hashable, Sendable, JSON.Coded {
        indirect case applyPatchCreateFileOperationParam(OpenAI.ApplyPatchCreateFileOperationParam)
        indirect case applyPatchDeleteFileOperationParam(OpenAI.ApplyPatchDeleteFileOperationParam)
        indirect case applyPatchUpdateFileOperationParam(OpenAI.ApplyPatchUpdateFileOperationParam)
        case other(JSON)
    }
}

extension OpenAI.ApplyPatchOperationParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create_file") { return .applyPatchCreateFileOperationParam(try OpenAI.ApplyPatchCreateFileOperationParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_file") { return .applyPatchUpdateFileOperationParam(try OpenAI.ApplyPatchUpdateFileOperationParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delete_file") { return .applyPatchDeleteFileOperationParam(try OpenAI.ApplyPatchDeleteFileOperationParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .applyPatchCreateFileOperationParam(let value): try OpenAI.ApplyPatchCreateFileOperationParam.coder.json(value)
                case .applyPatchDeleteFileOperationParam(let value): try OpenAI.ApplyPatchDeleteFileOperationParam.coder.json(value)
                case .applyPatchUpdateFileOperationParam(let value): try OpenAI.ApplyPatchUpdateFileOperationParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
