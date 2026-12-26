public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaApplyPatchOperationParam: Hashable, Sendable, JSON.Coded {
        indirect case betaApplyPatchCreateFileOperationParam(OpenAI.BetaApplyPatchCreateFileOperationParam)
        indirect case betaApplyPatchDeleteFileOperationParam(OpenAI.BetaApplyPatchDeleteFileOperationParam)
        indirect case betaApplyPatchUpdateFileOperationParam(OpenAI.BetaApplyPatchUpdateFileOperationParam)
        case other(JSON)
    }
}

extension OpenAI.BetaApplyPatchOperationParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create_file") {
                    return .betaApplyPatchCreateFileOperationParam(try OpenAI.BetaApplyPatchCreateFileOperationParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("update_file") {
                    return .betaApplyPatchUpdateFileOperationParam(try OpenAI.BetaApplyPatchUpdateFileOperationParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("delete_file") {
                    return .betaApplyPatchDeleteFileOperationParam(try OpenAI.BetaApplyPatchDeleteFileOperationParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaApplyPatchCreateFileOperationParam(let value): try OpenAI.BetaApplyPatchCreateFileOperationParam.coder.json(value)
                case .betaApplyPatchDeleteFileOperationParam(let value): try OpenAI.BetaApplyPatchDeleteFileOperationParam.coder.json(value)
                case .betaApplyPatchUpdateFileOperationParam(let value): try OpenAI.BetaApplyPatchUpdateFileOperationParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
