public import IETF_RFC_8259

extension OpenAI.Chat.Completions {
    public enum Format: Sendable, Hashable {
        case text

        case object

        case schema(name: String, schema: IETF.RFC.`8259`.Value, strict: Bool?)
    }
}

extension OpenAI.Chat.Completions.Format {
    public init(json: IETF.RFC.`8259`.Value) throws(OpenAI.Decode.Error) {
        let fields = try OpenAI.Decode.Fields(json, "response_format")
        switch try fields.the("type", fields.string) {
        case "text": self = .text

        case "json_object": self = .object

        case "json_schema":
            let format = try OpenAI.Decode.Fields(fields.required("json_schema"), "json_schema")
            self = .schema(
                name: try format.the("name", format.string),
                schema: try format.required("schema"),
                strict: try format.bool("strict")
            )

        default: throw .mismatch("type")
        }
    }

    public var json: IETF.RFC.`8259`.Value {
        switch self {
        case .text: return .object(.init([("type", "text")]))

        case .object: return .object(.init([("type", "json_object")]))

        case .schema(let name, let schema, let strict):
            var fields: [(key: String, value: IETF.RFC.`8259`.Value)] = [
                ("name", .string(name)),
                ("schema", schema),
            ]
            if let strict { fields.append(("strict", .bool(strict))) }
            return .object(.init([("type", "json_schema"), ("json_schema", .object(.init(fields)))]))
        }
    }
}
