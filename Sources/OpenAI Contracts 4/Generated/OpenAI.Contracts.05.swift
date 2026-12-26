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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts4.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Characters: Characters.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts4.Videos.Characters.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VideoCharacterResource
            func get(characterId: String) async throws(OpenAI.Failure) -> OpenAI.VideoCharacterResource
        }
    }
}

extension OpenAIContracts4.Videos.Characters: HTTP.Interface {}

extension OpenAIContracts4.Videos.Characters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/videos/characters"
        HTTP.Body.multipart(OpenAIContracts4.Videos.Characters.Request.Create.self)
    }
}

extension OpenAIContracts4.Videos.Characters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/videos/characters"
        \.characterId
    }
}

extension OpenAIContracts4.Videos.Characters {
    public enum Request {}
}

extension OpenAIContracts4.Videos.Characters.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var video: HTTP.Body.Multipart.File
        public var name: String

        public init(video: HTTP.Body.Multipart.File, name: String) {
            self.video = video
            self.name = name
        }
    }
}

extension OpenAIContracts4.Videos.Characters.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let video = files["video"]?.first else { return nil }
        self.init(video: video, name: values.name)
    }

    public var values: Values { .init(name: name) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["video"] = [video]
        return parts
    }
}

extension OpenAIContracts4.Videos.Characters.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
