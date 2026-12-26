public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpecificApplyPatchParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SpecificApplyPatchParam.TypeValue

        public init() {
            self.type = .applyPatch
        }

        private init(type: OpenAI.SpecificApplyPatchParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.SpecificApplyPatchParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SpecificApplyPatchParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}
