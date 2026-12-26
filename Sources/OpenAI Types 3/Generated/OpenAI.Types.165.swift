public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookParams: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertRuleNotifications: Hashable, Sendable, JSON.Coded {
        public var webhook: OpenAI.Webhook
        public var email: OpenAI.Email

        public init(webhook: OpenAI.Webhook, email: OpenAI.Email) {
            self.webhook = webhook
            self.email = email
        }
    }
}
