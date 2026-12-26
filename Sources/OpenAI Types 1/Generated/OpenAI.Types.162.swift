public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertDimensions: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var model: String?
        public var serviceTier: String?
        public var observabilityTag: String?
        public var httpStatus: Int64?

        public init(projectId: String? = nil, model: String? = nil, serviceTier: String? = nil, observabilityTag: String? = nil, httpStatus: Int64? = nil) {
            self.projectId = projectId
            self.model = model
            self.serviceTier = serviceTier
            self.observabilityTag = observabilityTag
            self.httpStatus = httpStatus
        }
    }
}
