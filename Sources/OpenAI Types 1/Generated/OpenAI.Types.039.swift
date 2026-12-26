import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateModerationResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var model: String
        public var results: [OpenAI.CreateModerationResponse.Results]

        public init(id: String, model: String, results: [OpenAI.CreateModerationResponse.Results]) {
            self.id = id
            self.model = model
            self.results = results
        }
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarmIntent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarmInstructions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.Sexual {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.Violence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.ViolenceGraphic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes {
    public enum SelfHarm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes {
    public enum SelfHarmIntent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes {
    public enum SelfHarmInstructions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes {
    public enum Sexual: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes {
    public enum Violence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes {
    public enum ViolenceGraphic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}

extension OpenAI.CreateModerationResponse.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var hate: Bool
        @Named("hate/threatening")
        public var hateThreatening: Bool
        public var harassment: Bool
        @Named("harassment/threatening")
        public var harassmentThreatening: Bool
        @Named("self-harm")
        public var selfHarm: Bool
        @Named("self-harm/intent")
        public var selfHarmIntent: Bool
        @Named("self-harm/instructions")
        public var selfHarmInstructions: Bool
        public var sexual: Bool
        @Named("sexual/minors")
        public var sexualMinors: Bool
        public var violence: Bool
        @Named("violence/graphic")
        public var violenceGraphic: Bool
        public var illicit: Bool?
        @Named("illicit/violent")
        public var illicitViolent: Bool?

        public init(
            hate: Bool,
            hateThreatening: Bool,
            harassment: Bool,
            harassmentThreatening: Bool,
            selfHarm: Bool,
            selfHarmIntent: Bool,
            selfHarmInstructions: Bool,
            sexual: Bool,
            sexualMinors: Bool,
            violence: Bool,
            violenceGraphic: Bool,
            illicit: Bool? = nil,
            illicitViolent: Bool? = nil
        ) {
            self.hate = hate
            self.hateThreatening = hateThreatening
            self.harassment = harassment
            self.harassmentThreatening = harassmentThreatening
            self.selfHarm = selfHarm
            self.selfHarmIntent = selfHarmIntent
            self.selfHarmInstructions = selfHarmInstructions
            self.sexual = sexual
            self.sexualMinors = sexualMinors
            self.violence = violence
            self.violenceGraphic = violenceGraphic
            self.illicit = illicit
            self.illicitViolent = illicitViolent
        }
    }
}

extension OpenAI.CreateModerationResponse.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryScores: Hashable, Sendable, JSON.Coded {
        public var hate: Double
        @Named("hate/threatening")
        public var hateThreatening: Double
        public var harassment: Double
        @Named("harassment/threatening")
        public var harassmentThreatening: Double
        public var illicit: Double
        @Named("illicit/violent")
        public var illicitViolent: Double
        @Named("self-harm")
        public var selfHarm: Double
        @Named("self-harm/intent")
        public var selfHarmIntent: Double
        @Named("self-harm/instructions")
        public var selfHarmInstructions: Double
        public var sexual: Double
        @Named("sexual/minors")
        public var sexualMinors: Double
        public var violence: Double
        @Named("violence/graphic")
        public var violenceGraphic: Double

        public init(
            hate: Double,
            hateThreatening: Double,
            harassment: Double,
            harassmentThreatening: Double,
            illicit: Double,
            illicitViolent: Double,
            selfHarm: Double,
            selfHarmIntent: Double,
            selfHarmInstructions: Double,
            sexual: Double,
            sexualMinors: Double,
            violence: Double,
            violenceGraphic: Double
        ) {
            self.hate = hate
            self.hateThreatening = hateThreatening
            self.harassment = harassment
            self.harassmentThreatening = harassmentThreatening
            self.illicit = illicit
            self.illicitViolent = illicitViolent
            self.selfHarm = selfHarm
            self.selfHarmIntent = selfHarmIntent
            self.selfHarmInstructions = selfHarmInstructions
            self.sexual = sexual
            self.sexualMinors = sexualMinors
            self.violence = violence
            self.violenceGraphic = violenceGraphic
        }
    }
}

extension OpenAI.CreateModerationResponse.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryAppliedInputTypes: Hashable, Sendable, JSON.Coded {
        public var hate: [String]
        @Named("hate/threatening")
        public var hateThreatening: [String]
        public var harassment: [String]
        @Named("harassment/threatening")
        public var harassmentThreatening: [String]
        public var illicit: [String]
        @Named("illicit/violent")
        public var illicitViolent: [String]
        @Named("self-harm")
        public var selfHarm: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarm]
        @Named("self-harm/intent")
        public var selfHarmIntent: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarmIntent]
        @Named("self-harm/instructions")
        public var selfHarmInstructions: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarmInstructions]
        public var sexual: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.Sexual]
        @Named("sexual/minors")
        public var sexualMinors: [String]
        public var violence: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.Violence]
        @Named("violence/graphic")
        public var violenceGraphic: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.ViolenceGraphic]

        public init(
            hate: [String],
            hateThreatening: [String],
            harassment: [String],
            harassmentThreatening: [String],
            illicit: [String],
            illicitViolent: [String],
            selfHarm: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarm],
            selfHarmIntent: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarmIntent],
            selfHarmInstructions: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.SelfHarmInstructions],
            sexual: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.Sexual],
            sexualMinors: [String],
            violence: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.Violence],
            violenceGraphic: [OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes.ViolenceGraphic]
        ) {
            self.hate = hate
            self.hateThreatening = hateThreatening
            self.harassment = harassment
            self.harassmentThreatening = harassmentThreatening
            self.illicit = illicit
            self.illicitViolent = illicitViolent
            self.selfHarm = selfHarm
            self.selfHarmIntent = selfHarmIntent
            self.selfHarmInstructions = selfHarmInstructions
            self.sexual = sexual
            self.sexualMinors = sexualMinors
            self.violence = violence
            self.violenceGraphic = violenceGraphic
        }
    }
}

extension OpenAI.CreateModerationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var flagged: Bool
        public var categories: OpenAI.CreateModerationResponse.Results.Categories
        public var categoryScores: OpenAI.CreateModerationResponse.Results.CategoryScores
        public var categoryAppliedInputTypes: OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes

        public init(
            flagged: Bool,
            categories: OpenAI.CreateModerationResponse.Results.Categories,
            categoryScores: OpenAI.CreateModerationResponse.Results.CategoryScores,
            categoryAppliedInputTypes: OpenAI.CreateModerationResponse.Results.CategoryAppliedInputTypes
        ) {
            self.flagged = flagged
            self.categories = categories
            self.categoryScores = categoryScores
            self.categoryAppliedInputTypes = categoryAppliedInputTypes
        }
    }
}
