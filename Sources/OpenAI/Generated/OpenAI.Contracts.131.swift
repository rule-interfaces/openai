public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension OpenAI.API.Videos {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(videoId: String, _ query: OpenAI.API.Videos.Content.Request.GetQuery) async throws(OpenAI.Failure) -> String
        }
    }
}

extension OpenAI.API.Videos.Content: HTTP.Interface {}

extension OpenAI.API.Videos.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/videos"
        \.videoId
        "content"
        HTTP.Query.form(OpenAI.API.Videos.Content.Request.GetQuery.self)
    }
}

extension OpenAI.API.Videos.Content {
    public enum Request {}
}

extension OpenAI.API.Videos.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var variant: OpenAI.API.Videos.Content.Request.GetQuery.Variant?

        public init(variant: OpenAI.API.Videos.Content.Request.GetQuery.Variant? = nil) {
            self.variant = variant
        }
    }
}

extension OpenAI.API.Videos.Content.Request.GetQuery {
    public enum Variant: String, Hashable, Sendable, Form.Coded {
        case video
        case thumbnail
        case spritesheet
    }
}
