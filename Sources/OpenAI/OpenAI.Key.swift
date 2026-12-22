extension OpenAI {
    public struct Key: Sendable, Equatable {
        package let text: String

        public init(_ text: String) throws(OpenAI.Key.Error) {
            guard !text.isEmpty else { throw .empty }
            self.text = text
        }
    }
}

extension OpenAI.Key: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
    public var description: String { "OpenAI.Key(redacted)" }

    public var debugDescription: String { description }

    public var customMirror: Mirror { Mirror(self, children: [], displayStyle: .struct) }
}

extension OpenAI.Key: Swift.Hashable {}
