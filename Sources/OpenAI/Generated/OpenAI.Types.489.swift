public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputContent: Hashable, Sendable, JSON.Coded {
        public var stdout: String
        public var stderr: String
        public var outcome: OpenAI.BetaFunctionShellCallOutputContent.Outcome
        public var createdBy: String?

        public init(stdout: String, stderr: String, outcome: OpenAI.BetaFunctionShellCallOutputContent.Outcome, createdBy: String? = nil) {
            self.stdout = stdout
            self.stderr = stderr
            self.outcome = outcome
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaFunctionShellCallOutputContent {
    public enum Outcome: Hashable, Sendable, JSON.Coded {
        indirect case betaFunctionShellCallOutputTimeoutOutcome(OpenAI.BetaFunctionShellCallOutputTimeoutOutcome)
        indirect case betaFunctionShellCallOutputExitOutcome(OpenAI.BetaFunctionShellCallOutputExitOutcome)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("exit") { return .betaFunctionShellCallOutputExitOutcome(try OpenAI.BetaFunctionShellCallOutputExitOutcome.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("timeout") {
                        return .betaFunctionShellCallOutputTimeoutOutcome(try OpenAI.BetaFunctionShellCallOutputTimeoutOutcome.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaFunctionShellCallOutputTimeoutOutcome(let value): try OpenAI.BetaFunctionShellCallOutputTimeoutOutcome.coder.json(value)
                    case .betaFunctionShellCallOutputExitOutcome(let value): try OpenAI.BetaFunctionShellCallOutputExitOutcome.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchCreateFileOperation: Hashable, Sendable, JSON.Coded {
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
    public struct BetaApplyPatchDeleteFileOperation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String

        public init(type: String, path: String) {
            self.type = type
            self.path = path
        }
    }
}
