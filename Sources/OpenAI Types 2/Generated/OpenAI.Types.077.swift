public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    public enum RealtimeAudioFormats: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.RealtimeAudioFormats.Object)
        indirect case objectValue(OpenAI.RealtimeAudioFormats.ObjectValue)
        indirect case objectValueValue(OpenAI.RealtimeAudioFormats.ObjectValueValue)
        case other(JSON)
    }
}

extension OpenAI.RealtimeAudioFormats {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try OpenAI.RealtimeAudioFormats.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .objectValue(try OpenAI.RealtimeAudioFormats.ObjectValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .objectValueValue(try OpenAI.RealtimeAudioFormats.ObjectValueValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenAI.RealtimeAudioFormats.Object.coder.json(value)
                case .objectValue(let value): try OpenAI.RealtimeAudioFormats.ObjectValue.coder.json(value)
                case .objectValueValue(let value): try OpenAI.RealtimeAudioFormats.ObjectValueValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeAudioFormats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var rate: Int64?

        public init(type: String? = nil, rate: Int64? = nil) {
            self.type = type
            self.rate = rate
        }
    }
}

extension OpenAI.RealtimeAudioFormats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.RealtimeAudioFormats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}
