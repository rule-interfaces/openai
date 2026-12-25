extension OpenAI.ChatCompletionMessageToolCallChunk {
    public static func join(
        _ parts: some Swift.Sequence<Self>
    ) throws(OpenAI.Streams.Incomplete) -> [OpenAI.ChatCompletionMessageToolCall] {
        var calls: [Int64: (id: String?, name: String?, arguments: String)] = [:]
        for part in parts {
            var call = calls[part.index] ?? (nil, nil, "")
            if call.id == nil { call.id = part.id }
            if let name = part.function?.name { call.name = (call.name ?? "") + name }
            if let arguments = part.function?.arguments { call.arguments += arguments }
            calls[part.index] = call
        }
        var joined: [OpenAI.ChatCompletionMessageToolCall] = []
        for (_, call) in calls.sorted(by: { $0.key < $1.key }) {
            guard let id = call.id else { throw .id }
            guard let name = call.name else { throw .name }
            joined.append(.init(id: id, type: "function", function: .init(name: name, arguments: call.arguments)))
        }
        return joined
    }
}
