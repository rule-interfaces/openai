public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextWatermarking: TextWatermarking.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationTextWatermarkingResource
            func update(_ request: OpenAI.API.Organization.TextWatermarking.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationTextWatermarkingResource
        }
    }
}

extension OpenAI.API.Organization.TextWatermarking: HTTP.Interface {}

extension OpenAI.API.Organization.TextWatermarking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/text_watermarking"
    }
}

extension OpenAI.API.Organization.TextWatermarking.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/text_watermarking"
        HTTP.Body.json(OpenAI.API.Organization.TextWatermarking.Request.Update.self)
    }
}

extension OpenAI.API.Organization.TextWatermarking {
    public enum Request {}
}

extension OpenAI.API.Organization.TextWatermarking.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabledModelIds: [String]?

        public init(enabledModelIds: [String]? = nil) {
            self.enabledModelIds = enabledModelIds
        }
    }
}
