public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAlertRuleNotificationsParams: Hashable, Sendable, JSON.Coded {
        public var webhook: OpenAI.UpdateWebhookParams?
        public var email: OpenAI.UpdateEmailParams?

        public init(webhook: OpenAI.UpdateWebhookParams? = nil, email: OpenAI.UpdateEmailParams? = nil) {
            self.webhook = webhook
            self.email = email
        }
    }
}
