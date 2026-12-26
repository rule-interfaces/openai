public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI {
    public enum AssistantStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case threadStreamEvent(OpenAI.AssistantStreamEvent.ThreadStreamEvent)
        indirect case runStreamEvent(OpenAI.RunStreamEvent)
        indirect case runStepStreamEvent(OpenAI.RunStepStreamEvent)
        indirect case messageStreamEvent(OpenAI.MessageStreamEvent)
        indirect case errorEvent(OpenAI.ErrorEvent)
        indirect case doneEvent(OpenAI.DoneEvent)
        case other(JSON)
    }
}

extension OpenAI.AssistantStreamEvent.ThreadStreamEvent.Event {
    public var description: String { rawValue }
}

extension OpenAI.AssistantStreamEvent.ThreadStreamEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadCreated = "thread.created"
    }
}

extension OpenAI.AssistantStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("done") && json["data"] == .string("[DONE]") { return .doneEvent(try OpenAI.DoneEvent.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("error") { return .errorEvent(try OpenAI.ErrorEvent.coder.parse(json: json)) }
                if true {
                    do throws(JSON.Error) {
                        return .threadStreamEvent(try OpenAI.AssistantStreamEvent.ThreadStreamEvent.coder.parse(json: json))
                    } catch {}
                }
                if true {
                    do throws(JSON.Error) {
                        return .runStreamEvent(try OpenAI.RunStreamEvent.coder.parse(json: json))
                    } catch {}
                }
                if true {
                    do throws(JSON.Error) {
                        return .runStepStreamEvent(try OpenAI.RunStepStreamEvent.coder.parse(json: json))
                    } catch {}
                }
                if true { return .messageStreamEvent(try OpenAI.MessageStreamEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .threadStreamEvent(let value): try OpenAI.AssistantStreamEvent.ThreadStreamEvent.coder.json(value)
                case .runStreamEvent(let value): try OpenAI.RunStreamEvent.coder.json(value)
                case .runStepStreamEvent(let value): try OpenAI.RunStepStreamEvent.coder.json(value)
                case .messageStreamEvent(let value): try OpenAI.MessageStreamEvent.coder.json(value)
                case .errorEvent(let value): try OpenAI.ErrorEvent.coder.json(value)
                case .doneEvent(let value): try OpenAI.DoneEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.AssistantStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadStreamEvent: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.AssistantStreamEvent.ThreadStreamEvent.Event
        public var data: OpenAI.ThreadObject
        public var enabled: Bool?

        public init(data: OpenAI.ThreadObject, enabled: Bool? = nil) {
            self.data = data
            self.enabled = enabled
            self.event = .threadCreated
        }

        private init(event: OpenAI.AssistantStreamEvent.ThreadStreamEvent.Event, data: OpenAI.ThreadObject, enabled: Bool?) {
            self.event = event
            self.data = data
            self.enabled = enabled
        }
    }
}
