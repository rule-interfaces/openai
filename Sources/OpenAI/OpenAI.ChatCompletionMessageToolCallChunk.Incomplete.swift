extension OpenAI.ChatCompletionMessageToolCallChunk {
    public enum Incomplete: Swift.Error, Hashable, Sendable {
        case id
        case name
    }
}
