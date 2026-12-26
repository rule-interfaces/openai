public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedAutomationResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedAutomationResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .agentAutomationDeleted
        }

        private init(id: String, object: OpenAI.DeletedAutomationResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedAutomationResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedAutomationResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentAutomationDeleted = "agent.automation.deleted"
    }
}
