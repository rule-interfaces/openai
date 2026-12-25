public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseUsageResource: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var inputTokensDetails: OpenAI.InputTokensDetailsResource
        public var outputTokens: Int64
        public var outputTokensDetails: OpenAI.OutputTokensDetailsResource
        public var totalTokens: Int64

        public init(inputTokens: Int64, inputTokensDetails: OpenAI.InputTokensDetailsResource, outputTokens: Int64, outputTokensDetails: OpenAI.OutputTokensDetailsResource, totalTokens: Int64) {
            self.inputTokens = inputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokens = outputTokens
            self.outputTokensDetails = outputTokensDetails
            self.totalTokens = totalTokens
        }
    }
}

extension OpenAI {
    public enum AutomationInvocationSourceResource: Hashable, Sendable, JSON.Coded {
        indirect case automationInvocationSourceResourceManual(OpenAI.AutomationInvocationSourceResourceManual)
        indirect case automationInvocationSourceResourceAutomation(OpenAI.AutomationInvocationSourceResourceAutomation)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("automation") {
                        return .automationInvocationSourceResourceAutomation(try OpenAI.AutomationInvocationSourceResourceAutomation.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("manual") {
                        return .automationInvocationSourceResourceManual(try OpenAI.AutomationInvocationSourceResourceManual.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .automationInvocationSourceResourceManual(let value): try OpenAI.AutomationInvocationSourceResourceManual.coder.json(value)
                    case .automationInvocationSourceResourceAutomation(let value): try OpenAI.AutomationInvocationSourceResourceAutomation.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationInvocationErrorResource: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}
