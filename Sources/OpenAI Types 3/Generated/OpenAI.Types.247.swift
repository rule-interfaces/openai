public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenToolCallError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var message: String
        public var code: String?
        public var param: String?
        public var moderationDetails: OpenAI.BetaImageGenToolCallModerationDetails?

        public init(type: String, message: String, code: String? = nil, param: String? = nil, moderationDetails: OpenAI.BetaImageGenToolCallModerationDetails? = nil) {
            self.type = type
            self.message = message
            self.code = code
            self.param = param
            self.moderationDetails = moderationDetails
        }
    }
}
