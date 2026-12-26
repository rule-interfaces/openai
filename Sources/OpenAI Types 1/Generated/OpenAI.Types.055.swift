public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedHealthAlertRuleResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedHealthAlertRuleResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .healthAlertRuleDeleted
        }

        private init(id: String, object: OpenAI.DeletedHealthAlertRuleResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedHealthAlertRuleResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedHealthAlertRuleResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case healthAlertRuleDeleted = "health.alert_rule.deleted"
    }
}
