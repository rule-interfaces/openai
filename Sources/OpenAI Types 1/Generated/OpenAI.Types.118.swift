public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSpecificApplyPatchParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaSpecificApplyPatchParam.TypeValue

        public init() {
            self.type = .applyPatch
        }

        private init(type: OpenAI.BetaSpecificApplyPatchParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaSpecificApplyPatchParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaSpecificApplyPatchParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}
