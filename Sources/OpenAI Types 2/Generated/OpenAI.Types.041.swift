public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectTextWatermarkingResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectTextWatermarkingResource.Object
        public var source: OpenAI.ProjectTextWatermarkingResource.Source
        public var enabledModelIds: [String]

        public init(source: OpenAI.ProjectTextWatermarkingResource.Source, enabledModelIds: [String]) {
            self.source = source
            self.enabledModelIds = enabledModelIds
            self.object = .projectTextWatermarking
        }

        private init(object: OpenAI.ProjectTextWatermarkingResource.Object, source: OpenAI.ProjectTextWatermarkingResource.Source, enabledModelIds: [String]) {
            self.object = object
            self.source = source
            self.enabledModelIds = enabledModelIds
        }
    }
}

extension OpenAI.ProjectTextWatermarkingResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectTextWatermarkingResource.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization_default": .organizationDefault
            case "project_override": .projectOverride
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organizationDefault: "organization_default"
        case .projectOverride: "project_override"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProjectTextWatermarkingResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectTextWatermarking = "project.text_watermarking"
    }
}

extension OpenAI.ProjectTextWatermarkingResource {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organizationDefault
        case projectOverride
        case other(String)
    }
}
