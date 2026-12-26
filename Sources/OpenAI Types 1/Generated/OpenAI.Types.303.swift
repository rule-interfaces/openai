public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResourceSelfHosted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EnvironmentResourceSelfHosted.TypeValue
        public var remoteUrl: String
        public var id: String
        public var workspaceDirectory: String
        public var capabilityDirectories: [String]

        public init(remoteUrl: String, id: String, workspaceDirectory: String, capabilityDirectories: [String]) {
            self.remoteUrl = remoteUrl
            self.id = id
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
            self.type = .selfHosted
        }

        private init(type: OpenAI.EnvironmentResourceSelfHosted.TypeValue, remoteUrl: String, id: String, workspaceDirectory: String, capabilityDirectories: [String]) {
            self.type = type
            self.remoteUrl = remoteUrl
            self.id = id
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
        }
    }
}

extension OpenAI.EnvironmentResourceSelfHosted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EnvironmentResourceSelfHosted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfHosted = "self_hosted"
    }
}
