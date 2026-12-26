public import Form
public import JSON

extension OpenAI {
    public static func read<C: Form.Coding>(_ coder: C, _ node: Form.Node) -> C.Output? {
        var node = node
        do throws(C.Failure) {
            return try coder.parse(&node)
        } catch {
            return nil
        }
    }
}

extension OpenAI {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension OpenAI {
    public struct Choices<Output>: Sendable {
        let read: @Sendable (Form.Node) throws(Form.Error) -> Output
        let write: @Sendable (Output, inout Form.Node) throws(Form.Error) -> Void

        public init(
            read: @escaping @Sendable (Form.Node) throws(Form.Error) -> Output,
            write: @escaping @Sendable (Output, inout Form.Node) throws(Form.Error) -> Void
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension OpenAI.Choices: Form.Coding {
    public typealias Input = Form.Node
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Output { try read(input) }

    public func serialize(_ output: borrowing Output, into buffer: inout Form.Node) throws(Form.Error) { try write(copy output, &buffer) }
}

extension OpenAI {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension OpenAI.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}
