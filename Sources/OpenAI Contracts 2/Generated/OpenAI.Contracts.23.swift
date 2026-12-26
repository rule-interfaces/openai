public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextWatermarking: TextWatermarking.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationTextWatermarkingResource
            func update(_ request: OpenAIContracts2.Organization.TextWatermarking.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationTextWatermarkingResource
        }
    }
}

extension OpenAIContracts2.Organization.TextWatermarking: HTTP.Interface {}

extension OpenAIContracts2.Organization.TextWatermarking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/text_watermarking"
    }
}

extension OpenAIContracts2.Organization.TextWatermarking.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/text_watermarking"
        HTTP.Body.json(OpenAIContracts2.Organization.TextWatermarking.Request.Update.self)
    }
}

extension OpenAIContracts2.Organization.TextWatermarking {
    public enum Request {}
}

extension OpenAIContracts2.Organization.TextWatermarking.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabledModelIds: [String]?

        public init(enabledModelIds: [String]? = nil) {
            self.enabledModelIds = enabledModelIds
        }
    }
}
