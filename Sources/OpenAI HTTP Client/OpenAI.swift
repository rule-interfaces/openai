#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import OpenAI

    extension OpenAI {
        public static let base = IETF.RFC.`3986`.URI(unchecked: "https://api.openai.com/v1")

        public static func client(
            key: OpenAI.Key,
            base: IETF.RFC.`3986`.URI = OpenAI.base,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: key.text)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return
                try client
                .prepared { request throws(HTTP.Client.Error) in
                    guard case .origin(let path, let query) = request.target, path.firstSegment == "v1" else {
                        throw .malformed
                    }
                    let prefix = (base.path?.segments ?? []).filter { !$0.isEmpty }
                    var request = request
                    do {
                        let joined = try IETF.RFC.`3986`.URI.Path(segments: prefix + path.dropFirst())
                        request.target = .resource(try base.settingPath(joined).settingQuery(query))
                    } catch {
                        throw .malformed
                    }
                    return request
                }
                .bearer(bearer)
        }
    }
#endif
