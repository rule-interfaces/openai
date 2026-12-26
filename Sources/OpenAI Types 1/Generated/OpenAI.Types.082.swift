public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentPackagesParam: Hashable, Sendable, JSON.Coded {
        public var python: [String]?
        public var system: [String]?
        public var npm: [String]?

        public init(python: [String]? = nil, system: [String]? = nil, npm: [String]? = nil) {
            self.python = python
            self.system = system
            self.npm = npm
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesktopParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
