public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRequiredActionResourceEnvironmentConnection: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionRequiredActionResourceEnvironmentConnection.TypeValue
        public var environmentId: String

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .environmentConnection
        }

        private init(type: OpenAI.SessionRequiredActionResourceEnvironmentConnection.TypeValue, environmentId: String) {
            self.type = type
            self.environmentId = environmentId
        }
    }
}

extension OpenAI.SessionRequiredActionResourceEnvironmentConnection.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionRequiredActionResourceEnvironmentConnection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case environmentConnection = "environment_connection"
    }
}
