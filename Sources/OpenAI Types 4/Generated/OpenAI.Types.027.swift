public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectHostedToolPermissions: Hashable, Sendable, JSON.Coded {
        public var fileSearch: OpenAI.HostedToolPermission
        public var webSearch: OpenAI.HostedToolPermission
        public var imageGeneration: OpenAI.HostedToolPermission
        public var mcp: OpenAI.HostedToolPermission
        public var codeInterpreter: OpenAI.HostedToolPermission

        public init(
            fileSearch: OpenAI.HostedToolPermission,
            webSearch: OpenAI.HostedToolPermission,
            imageGeneration: OpenAI.HostedToolPermission,
            mcp: OpenAI.HostedToolPermission,
            codeInterpreter: OpenAI.HostedToolPermission
        ) {
            self.fileSearch = fileSearch
            self.webSearch = webSearch
            self.imageGeneration = imageGeneration
            self.mcp = mcp
            self.codeInterpreter = codeInterpreter
        }
    }
}
