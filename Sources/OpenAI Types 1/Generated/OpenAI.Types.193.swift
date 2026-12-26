public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentPackagesResource: Hashable, Sendable, JSON.Coded {
        public var python: [String]
        public var system: [String]
        public var npm: [String]

        public init(python: [String], system: [String], npm: [String]) {
            self.python = python
            self.system = system
            self.npm = npm
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesktopResource: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
