public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationEnvironmentResourceSelfHosted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationEnvironmentResourceSelfHosted.TypeValue
        public var workspaceDirectory: String
        public var capabilityDirectories: [String]
        public var environmentId: String?

        public init(workspaceDirectory: String, capabilityDirectories: [String], environmentId: String? = nil) {
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
            self.environmentId = environmentId
            self.type = .selfHosted
        }

        private init(type: OpenAI.AutomationEnvironmentResourceSelfHosted.TypeValue, workspaceDirectory: String, capabilityDirectories: [String], environmentId: String?) {
            self.type = type
            self.workspaceDirectory = workspaceDirectory
            self.capabilityDirectories = capabilityDirectories
            self.environmentId = environmentId
        }
    }
}

extension OpenAI.AutomationEnvironmentResourceSelfHosted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationEnvironmentResourceSelfHosted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfHosted = "self_hosted"
    }
}
