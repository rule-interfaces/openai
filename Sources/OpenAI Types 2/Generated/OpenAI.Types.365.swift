public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificApplyPatchParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificApplyPatchParam.TypeValue

        public init() {
            self.type = .applyPatch
        }

        private init(type: OpenAI.LiveSpecificApplyPatchParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificApplyPatchParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificApplyPatchParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}
