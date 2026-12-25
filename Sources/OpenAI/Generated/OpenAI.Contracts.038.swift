public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Images {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variations: Variations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Images.Variations.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse
        }
    }
}

extension OpenAI.API.Images.Variations: HTTP.Interface {}

extension OpenAI.API.Images.Variations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/images/variations"
        HTTP.Body.multipart(OpenAI.API.Images.Variations.Request.Create.self)
    }
}

extension OpenAI.API.Images.Variations {
    public enum Request {}
}

extension OpenAI.API.Images.Variations.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var image: HTTP.Body.Multipart.File
        public var model: String?
        public var n: Int64?
        public var responseFormat: OpenAI.API.Images.Variations.Request.Create.Values.ResponseFormat?
        public var size: OpenAI.API.Images.Variations.Request.Create.Values.Size?
        public var user: String?

        public init(
            image: HTTP.Body.Multipart.File,
            model: String? = nil,
            n: Int64? = nil,
            responseFormat: OpenAI.API.Images.Variations.Request.Create.Values.ResponseFormat? = nil,
            size: OpenAI.API.Images.Variations.Request.Create.Values.Size? = nil,
            user: String? = nil
        ) {
            self.image = image
            self.model = model
            self.n = n
            self.responseFormat = responseFormat
            self.size = size
            self.user = user
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            guard let image = files["image"]?.first else { return nil }
            self.init(image: image, model: values.model, n: values.n, responseFormat: values.responseFormat, size: values.size, user: values.user)
        }

        public var values: Values { .init(model: model, n: n, responseFormat: responseFormat, size: size, user: user) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            var parts: [String: [HTTP.Body.Multipart.File]] = [:]
            parts["image"] = [image]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var model: String?
            public var n: Int64?
            public var responseFormat: OpenAI.API.Images.Variations.Request.Create.Values.ResponseFormat?
            public var size: OpenAI.API.Images.Variations.Request.Create.Values.Size?
            public var user: String?

            public init(
                model: String? = nil,
                n: Int64? = nil,
                responseFormat: OpenAI.API.Images.Variations.Request.Create.Values.ResponseFormat? = nil,
                size: OpenAI.API.Images.Variations.Request.Create.Values.Size? = nil,
                user: String? = nil
            ) {
                self.model = model
                self.n = n
                self.responseFormat = responseFormat
                self.size = size
                self.user = user
            }
        }
    }
}

extension OpenAI.API.Images.Variations.Request.Create.Values {
    public enum ResponseFormat: String, Hashable, Sendable, Form.Coded {
        case url
        case b64Json = "b64_json"
    }
}

extension OpenAI.API.Images.Variations.Request.Create.Values {
    public enum Size: String, Hashable, Sendable, Form.Coded {
        case _256X256 = "256x256"
        case _512X512 = "512x512"
        case _1024X1024 = "1024x1024"
    }
}
