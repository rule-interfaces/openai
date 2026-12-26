public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthAlertRulePageResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.HealthAlertRulePageResource.Object
        public var data: [OpenAI.HealthAlertRuleResource]
        public var hasMore: Bool
        public var next: String?

        public init(data: [OpenAI.HealthAlertRuleResource], hasMore: Bool, next: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.next = next
            self.object = .page
        }

        private init(object: OpenAI.HealthAlertRulePageResource.Object, data: [OpenAI.HealthAlertRuleResource], hasMore: Bool, next: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI.HealthAlertRulePageResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.HealthAlertRulePageResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
