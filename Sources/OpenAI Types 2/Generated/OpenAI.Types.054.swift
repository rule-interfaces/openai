public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateExternalKeyResource: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationTextWatermarkingResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationTextWatermarkingResource.Object
        public var enabledModelIds: [String]

        public init(enabledModelIds: [String]) {
            self.enabledModelIds = enabledModelIds
            self.object = .organizationTextWatermarking
        }

        private init(object: OpenAI.OrganizationTextWatermarkingResource.Object, enabledModelIds: [String]) {
            self.object = object
            self.enabledModelIds = enabledModelIds
        }
    }
}

extension OpenAI.OrganizationTextWatermarkingResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationTextWatermarkingResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationTextWatermarking = "organization.text_watermarking"
    }
}
