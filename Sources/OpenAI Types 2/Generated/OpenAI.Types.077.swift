public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    public enum RealtimeAudioFormats: Hashable, Sendable, JSON.Coded {
        indirect case pcmAudioFormat(OpenAI.RealtimeAudioFormats.PcmAudioFormat)
        indirect case pcmuAudioFormat(OpenAI.RealtimeAudioFormats.PcmuAudioFormat)
        indirect case pcmaAudioFormat(OpenAI.RealtimeAudioFormats.PcmaAudioFormat)
        case other(JSON)
    }
}

extension OpenAI.RealtimeAudioFormats {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .pcmAudioFormat(try OpenAI.RealtimeAudioFormats.PcmAudioFormat.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .pcmuAudioFormat(try OpenAI.RealtimeAudioFormats.PcmuAudioFormat.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .pcmaAudioFormat(try OpenAI.RealtimeAudioFormats.PcmaAudioFormat.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pcmAudioFormat(let value): try OpenAI.RealtimeAudioFormats.PcmAudioFormat.coder.json(value)
                case .pcmuAudioFormat(let value): try OpenAI.RealtimeAudioFormats.PcmuAudioFormat.coder.json(value)
                case .pcmaAudioFormat(let value): try OpenAI.RealtimeAudioFormats.PcmaAudioFormat.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeAudioFormats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PcmAudioFormat: Hashable, Sendable, JSON.Coded {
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
    public struct PcmuAudioFormat: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.RealtimeAudioFormats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PcmaAudioFormat: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}
