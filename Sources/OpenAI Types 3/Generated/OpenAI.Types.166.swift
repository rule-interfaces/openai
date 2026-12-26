public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsUsageBucket: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.DecisionsUsageBucket.Object
        public var startTime: Int64
        public var endTime: Int64
        public var results: [OpenAI.DecisionsUsageResult]

        public init(startTime: Int64, endTime: Int64, results: [OpenAI.DecisionsUsageResult]) {
            self.startTime = startTime
            self.endTime = endTime
            self.results = results
            self.object = .bucket
        }

        private init(object: OpenAI.DecisionsUsageBucket.Object, startTime: Int64, endTime: Int64, results: [OpenAI.DecisionsUsageResult]) {
            self.object = object
            self.startTime = startTime
            self.endTime = endTime
            self.results = results
        }
    }
}

extension OpenAI.DecisionsUsageBucket.Object {
    public var description: String { rawValue }
}

extension OpenAI.DecisionsUsageBucket {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bucket
    }
}
