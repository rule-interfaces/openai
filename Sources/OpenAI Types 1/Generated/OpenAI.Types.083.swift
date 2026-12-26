public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedEnvironmentTemplateResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedEnvironmentTemplateResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .agentEnvironmentTemplateDeleted
        }

        private init(id: String, object: OpenAI.DeletedEnvironmentTemplateResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedEnvironmentTemplateResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedEnvironmentTemplateResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentEnvironmentTemplateDeleted = "agent.environment.template.deleted"
    }
}
