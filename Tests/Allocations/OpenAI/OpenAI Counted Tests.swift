#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenAI
    import Testing

    extension Allocations {
        static let request = OpenAI.Chat.Completions.Request(model: "a", messages: [.developer(.text("a"))])

        static let error = OpenAI.Error(message: "a", type: "a")

        @Test
        func `Request written`() {
            Self.record("OpenAI.Chat.Completions.Request.json", expected: 3) {
                Benchmark.consume(Self.request.json)
            }
            Self.record("OpenAI.Chat.Completions.Request.bytes", expected: 4) {
                Benchmark.consume(Self.request.bytes)
            }
            let body = OpenAI.Chat.Completions.Request.Body(streams: true)
            var buffer: [UInt8] = [1, 2, 3]
            Self.record("OpenAI.Chat.Completions.Request.Body.serialize(_:into:)", expected: 5) {
                do {
                    Benchmark.consume(try body.serialize(Self.request, into: &buffer))
                } catch {
                    Issue.record("the counted call threw")
                }
            }
        }

        @Test
        func `Error written`() {
            Self.record("OpenAI.Error.json", expected: 2) {
                Benchmark.consume(Self.error.json)
            }
            Self.record("OpenAI.Error.bytes", expected: 3) {
                Benchmark.consume(Self.error.bytes)
            }
        }

        @Test
        func `Objects written`() {
            let assistant = OpenAI.Chat.Completions.Message.Assistant()
            let choice = OpenAI.Chat.Completions.Completion.Choice(index: 1, message: assistant, finishReason: .stop)
            Self.record("OpenAI.Chat.Completions.Completion.Choice.json", expected: 2) {
                Benchmark.consume(choice.json)
            }
            Self.record("OpenAI.Chat.Completions.Message.Assistant.json", expected: 1) {
                Benchmark.consume(assistant.json)
            }
            let format = OpenAI.Chat.Completions.Format.text
            Self.record("OpenAI.Chat.Completions.Format.json", expected: 1) {
                Benchmark.consume(format.json)
            }
            let part = OpenAI.Chat.Completions.Message.Content.Part.text("a")
            Self.record("OpenAI.Chat.Completions.Message.Content.Part.json", expected: 1) {
                Benchmark.consume(part.json)
            }
            let message = OpenAI.Chat.Completions.Message.developer(.text("a"))
            Self.record("OpenAI.Chat.Completions.Message.json", expected: 1) {
                Benchmark.consume(message.json)
            }
            let usage = OpenAI.Chat.Completions.Usage(prompt: 1, completion: 1, total: 1)
            Self.record("OpenAI.Chat.Completions.Usage.json", expected: 1) {
                Benchmark.consume(usage.json)
            }
        }

        @Test
        func `Tools written`() {
            let tool = OpenAI.Chat.Completions.Tool(name: "a")
            Self.record("OpenAI.Chat.Completions.Tool.json", expected: 2) {
                Benchmark.consume(tool.json)
            }
            let call = OpenAI.Chat.Completions.Tool.Call(id: "a", name: "a", arguments: "a")
            Self.record("OpenAI.Chat.Completions.Tool.Call.json", expected: 2) {
                Benchmark.consume(call.json)
            }
            let delta = OpenAI.Chat.Completions.Tool.Call.Delta(index: 1)
            Self.record("OpenAI.Chat.Completions.Tool.Call.Delta.json", expected: 1) {
                Benchmark.consume(delta.json)
            }
            let result = OpenAI.Chat.Completions.Tool.Result(id: "a", content: .text("a"))
            Self.record("OpenAI.Chat.Completions.Tool.Result.json", expected: 1) {
                Benchmark.consume(result.json)
            }
        }

        @Test
        func `Routes`() {
            Self.record("OpenAI.Chat.Completions.Create.route", expected: 2) {
                Benchmark.consume(OpenAI.Chat.Completions.Create.route)
            }
            Self.record("OpenAI.Chat.Completions.Stream.route", expected: 2) {
                Benchmark.consume(OpenAI.Chat.Completions.Stream.route)
            }
        }
    }
#endif
