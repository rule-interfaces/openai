public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveApplyPatchToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveApplyPatchToolInputParam.TypeValue

        public init() {
            self.type = .applyPatch
        }

        private init(type: OpenAI.LiveApplyPatchToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveApplyPatchToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveApplyPatchToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}
