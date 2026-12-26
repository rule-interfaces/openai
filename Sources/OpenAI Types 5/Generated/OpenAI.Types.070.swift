public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicOrganizationCostBucketModel: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.PublicOrganizationCostBucketModel.Object
        public var startTime: Int64
        public var endTime: Int64
        public var results: [OpenAI.PublicOrganizationCostResultModel]

        public init(startTime: Int64, endTime: Int64, results: [OpenAI.PublicOrganizationCostResultModel]) {
            self.startTime = startTime
            self.endTime = endTime
            self.results = results
            self.object = .bucket
        }

        private init(object: OpenAI.PublicOrganizationCostBucketModel.Object, startTime: Int64, endTime: Int64, results: [OpenAI.PublicOrganizationCostResultModel]) {
            self.object = object
            self.startTime = startTime
            self.endTime = endTime
            self.results = results
        }
    }
}

extension OpenAI.PublicOrganizationCostBucketModel.Object {
    public var description: String { rawValue }
}

extension OpenAI.PublicOrganizationCostBucketModel {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bucket
    }
}
