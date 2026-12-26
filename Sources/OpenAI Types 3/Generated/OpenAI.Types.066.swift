public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedPluginParamInline: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedPluginParamInline.TypeValue
        public var name: String
        public var description: String
        public var source: OpenAI.InlineCapabilitySourceParamBase64

        public init(name: String, description: String, source: OpenAI.InlineCapabilitySourceParamBase64) {
            self.name = name
            self.description = description
            self.source = source
            self.type = .inline
        }

        private init(type: OpenAI.HostedPluginParamInline.TypeValue, name: String, description: String, source: OpenAI.InlineCapabilitySourceParamBase64) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension OpenAI.HostedPluginParamInline.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedPluginParamInline {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
