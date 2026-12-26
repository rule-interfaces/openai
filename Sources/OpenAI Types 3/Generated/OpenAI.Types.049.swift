public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertRuleNotificationsParams: Hashable, Sendable, JSON.Coded {
        public var webhook: OpenAI.WebhookParams?
        public var email: OpenAI.EmailParams?

        public init(webhook: OpenAI.WebhookParams? = nil, email: OpenAI.EmailParams? = nil) {
            self.webhook = webhook
            self.email = email
        }
    }
}
