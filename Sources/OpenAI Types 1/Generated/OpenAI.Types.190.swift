public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedEnvironmentFileParamInline: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedEnvironmentFileParamInline.TypeValue
        public var data: String
        public var path: String

        public init(data: String, path: String) {
            self.data = data
            self.path = path
            self.type = .inline
        }

        private init(type: OpenAI.HostedEnvironmentFileParamInline.TypeValue, data: String, path: String) {
            self.type = type
            self.data = data
            self.path = path
        }
    }
}

extension OpenAI.HostedEnvironmentFileParamInline.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedEnvironmentFileParamInline {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
