public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import OpenAI_Types

extension OpenAIContracts4.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(videoId: String, _ query: OpenAIContracts4.Videos.Content.Request.GetQuery) async throws(OpenAI.Failure) -> String
        }
    }
}

extension OpenAIContracts4.Videos.Content: HTTP.Interface {}

extension OpenAIContracts4.Videos.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/videos/characters/{}")
        "v1/videos"
        \.videoId
        "content"
        HTTP.Query.form(OpenAIContracts4.Videos.Content.Request.GetQuery.self)
    }
}

extension OpenAIContracts4.Videos.Content {
    public enum Request {}
}

extension OpenAIContracts4.Videos.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var variant: OpenAIContracts4.Videos.Content.Request.GetQuery.Variant?

        public init(variant: OpenAIContracts4.Videos.Content.Request.GetQuery.Variant? = nil) {
            self.variant = variant
        }
    }
}

extension OpenAIContracts4.Videos.Content.Request.GetQuery.Variant {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Videos.Content.Request.GetQuery {
    public enum Variant: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case video
        case thumbnail
        case spritesheet
    }
}
