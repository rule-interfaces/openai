public import JSON
public import JSON_Macros

extension OpenAI {
    public enum BetaFunctionShellCallOutputOutcomeParam: Hashable, Sendable, JSON.Coded {
        indirect case betaFunctionShellCallOutputTimeoutOutcomeParam(OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam)
        indirect case betaFunctionShellCallOutputExitOutcomeParam(OpenAI.BetaFunctionShellCallOutputExitOutcomeParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("exit") {
                        return .betaFunctionShellCallOutputExitOutcomeParam(try OpenAI.BetaFunctionShellCallOutputExitOutcomeParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("timeout") {
                        return .betaFunctionShellCallOutputTimeoutOutcomeParam(try OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaFunctionShellCallOutputTimeoutOutcomeParam(let value): try OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam.coder.json(value)
                    case .betaFunctionShellCallOutputExitOutcomeParam(let value): try OpenAI.BetaFunctionShellCallOutputExitOutcomeParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchCreateFileOperationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String
        public var diff: String

        public init(type: String, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchDeleteFileOperationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String

        public init(type: String, path: String) {
            self.type = type
            self.path = path
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchUpdateFileOperationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String
        public var diff: String

        public init(type: String, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}
