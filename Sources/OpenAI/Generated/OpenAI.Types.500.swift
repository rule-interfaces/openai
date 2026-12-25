public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellActionParam: Hashable, Sendable, JSON.Coded {
        public var commands: [String]
        public var timeoutMs: Int64?
        public var maxOutputLength: Int64?

        public init(commands: [String], timeoutMs: Int64? = nil, maxOutputLength: Int64? = nil) {
            self.commands = commands
            self.timeoutMs = timeoutMs
            self.maxOutputLength = maxOutputLength
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputContentParam: Hashable, Sendable, JSON.Coded {
        public var stdout: String
        public var stderr: String
        public var outcome: OpenAI.BetaFunctionShellCallOutputOutcomeParam

        public init(stdout: String, stderr: String, outcome: OpenAI.BetaFunctionShellCallOutputOutcomeParam) {
            self.stdout = stdout
            self.stderr = stderr
            self.outcome = outcome
        }
    }
}

extension OpenAI {
    public enum BetaApplyPatchOperationParam: Hashable, Sendable, JSON.Coded {
        indirect case betaApplyPatchCreateFileOperationParam(OpenAI.BetaApplyPatchCreateFileOperationParam)
        indirect case betaApplyPatchDeleteFileOperationParam(OpenAI.BetaApplyPatchDeleteFileOperationParam)
        indirect case betaApplyPatchUpdateFileOperationParam(OpenAI.BetaApplyPatchUpdateFileOperationParam)
        case other(JSON)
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
}
