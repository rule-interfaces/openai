extension OpenAI {
    public enum Incomplete: Swift.Error, Hashable, Sendable {
        case id
        case name
    }
}
