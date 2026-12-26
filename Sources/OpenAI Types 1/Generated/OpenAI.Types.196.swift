public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentParamSelfHosted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EnvironmentParamSelfHosted.TypeValue
        public var workspaceDirectory: String
        public var capabilityDirectories: [String]?

        public init(workspaceDirectory: String, capabilityDirectories: [String]? = nil) {
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
            self.type = .selfHosted
        }

        private init(type: OpenAI.EnvironmentParamSelfHosted.TypeValue, workspaceDirectory: String, capabilityDirectories: [String]?) {
            self.type = type
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
        }
    }
}

extension OpenAI.EnvironmentParamSelfHosted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EnvironmentParamSelfHosted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfHosted = "self_hosted"
    }
}
