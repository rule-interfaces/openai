public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageCodeInterpreterSessionsResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageCodeInterpreterSessionsResult.Object
        public var numSessions: Int64
        public var projectId: String?

        public init(numSessions: Int64, projectId: String? = nil) {
            self.numSessions = numSessions
            self.projectId = projectId
            self.object = .organizationUsageCodeInterpreterSessionsResult
        }

        private init(object: OpenAI.UsageCodeInterpreterSessionsResult.Object, numSessions: Int64, projectId: String?) {
            self.object = object
            self.numSessions = numSessions
            self.projectId = projectId
        }
    }
}

extension OpenAI.UsageCodeInterpreterSessionsResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageCodeInterpreterSessionsResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageCodeInterpreterSessionsResult = "organization.usage.code_interpreter_sessions.result"
    }
}
