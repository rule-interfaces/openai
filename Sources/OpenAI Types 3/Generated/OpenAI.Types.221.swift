public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialSessionAudioOutputParam: Hashable, Sendable, JSON.Coded {
        public var voice: OpenAI.LiveInitialSessionAudioOutputParam.Voice?
        public var gainDb: Double?

        public init(voice: OpenAI.LiveInitialSessionAudioOutputParam.Voice? = nil, gainDb: Double? = nil) {
            self.voice = voice
            self.gainDb = gainDb
        }
    }
}

extension OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aabha": .aabha
            case "alloy": .alloy
            case "ash": .ash
            case "bailin": .bailin
            case "ballad": .ballad
            case "beacon": .beacon
            case "bossa": .bossa
            case "brise": .brise
            case "calandria": .calandria
            case "cedar": .cedar
            case "cinder": .cinder
            case "compas": .compas
            case "coral": .coral
            case "delta": .delta
            case "destello": .destello
            case "echo": .echo
            case "flitz": .flitz
            case "gleam": .gleam
            case "halo": .halo
            case "harema": .harema
            case "hornero": .hornero
            case "juni": .juni
            case "lino": .lino
            case "luciernaga": .luciernaga
            case "marin": .marin
            case "meridian": .meridian
            case "nader": .nader
            case "nira": .nira
            case "noeul": .noeul
            case "nuri": .nuri
            case "orkun": .orkun
            case "pearl": .pearl
            case "quartz": .quartz
            case "ripple": .ripple
            case "sage": .sage
            case "sandeul": .sandeul
            case "senda": .senda
            case "shida": .shida
            case "shimmer": .shimmer
            case "sillage": .sillage
            case "stone": .stone
            case "tanyang": .tanyang
            case "tempo": .tempo
            case "verse": .verse
            case "vesper": .vesper
            case "willow": .willow
            case "yaz": .yaz
            case "yomna": .yomna
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aabha: "aabha"
        case .alloy: "alloy"
        case .ash: "ash"
        case .bailin: "bailin"
        case .ballad: "ballad"
        case .beacon: "beacon"
        case .bossa: "bossa"
        case .brise: "brise"
        case .calandria: "calandria"
        case .cedar: "cedar"
        case .cinder: "cinder"
        case .compas: "compas"
        case .coral: "coral"
        case .delta: "delta"
        case .destello: "destello"
        case .echo: "echo"
        case .flitz: "flitz"
        case .gleam: "gleam"
        case .halo: "halo"
        case .harema: "harema"
        case .hornero: "hornero"
        case .juni: "juni"
        case .lino: "lino"
        case .luciernaga: "luciernaga"
        case .marin: "marin"
        case .meridian: "meridian"
        case .nader: "nader"
        case .nira: "nira"
        case .noeul: "noeul"
        case .nuri: "nuri"
        case .orkun: "orkun"
        case .pearl: "pearl"
        case .quartz: "quartz"
        case .ripple: "ripple"
        case .sage: "sage"
        case .sandeul: "sandeul"
        case .senda: "senda"
        case .shida: "shida"
        case .shimmer: "shimmer"
        case .sillage: "sillage"
        case .stone: "stone"
        case .tanyang: "tanyang"
        case .tempo: "tempo"
        case .verse: "verse"
        case .vesper: "vesper"
        case .willow: "willow"
        case .yaz: "yaz"
        case .yomna: "yomna"
        case .other(let value): value
        }
    }
}

extension OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("aabha"),
                        .string("alloy"),
                        .string("ash"),
                        .string("bailin"),
                        .string("ballad"),
                        .string("beacon"),
                        .string("bossa"),
                        .string("brise"),
                        .string("calandria"),
                        .string("cedar"),
                        .string("cinder"),
                        .string("compas"),
                        .string("coral"),
                        .string("delta"),
                        .string("destello"),
                        .string("echo"),
                        .string("flitz"),
                        .string("gleam"),
                        .string("halo"),
                        .string("harema"),
                        .string("hornero"),
                        .string("juni"),
                        .string("lino"),
                        .string("luciernaga"),
                        .string("marin"),
                        .string("meridian"),
                        .string("nader"),
                        .string("nira"),
                        .string("noeul"),
                        .string("nuri"),
                        .string("orkun"),
                        .string("pearl"),
                        .string("quartz"),
                        .string("ripple"),
                        .string("sage"),
                        .string("sandeul"),
                        .string("senda"),
                        .string("shida"),
                        .string("shimmer"),
                        .string("sillage"),
                        .string("stone"),
                        .string("tanyang"),
                        .string("tempo"),
                        .string("verse"),
                        .string("vesper"),
                        .string("willow"),
                        .string("yaz"),
                        .string("yomna"),
                    ].contains(json)
                {
                    return .choice(try OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aabha
        case alloy
        case ash
        case bailin
        case ballad
        case beacon
        case bossa
        case brise
        case calandria
        case cedar
        case cinder
        case compas
        case coral
        case delta
        case destello
        case echo
        case flitz
        case gleam
        case halo
        case harema
        case hornero
        case juni
        case lino
        case luciernaga
        case marin
        case meridian
        case nader
        case nira
        case noeul
        case nuri
        case orkun
        case pearl
        case quartz
        case ripple
        case sage
        case sandeul
        case senda
        case shida
        case shimmer
        case sillage
        case stone
        case tanyang
        case tempo
        case verse
        case vesper
        case willow
        case yaz
        case yomna
        case other(String)
    }
}

extension OpenAI.LiveInitialSessionAudioOutputParam.Voice {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["id"]) { return .liveCustomVoiceParam(try OpenAI.LiveCustomVoiceParam.coder.parse(json: json)) }
                if true { return .any(try OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue.coder.json(value)
                case .liveCustomVoiceParam(let value): try OpenAI.LiveCustomVoiceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveInitialSessionAudioOutputParam.Voice {
    public enum AnyValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue.Choice)
        case other(JSON)
    }
}

extension OpenAI.LiveInitialSessionAudioOutputParam {
    public enum Voice: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.LiveInitialSessionAudioOutputParam.Voice.AnyValue)
        indirect case liveCustomVoiceParam(OpenAI.LiveCustomVoiceParam)
        case other(JSON)
    }
}
