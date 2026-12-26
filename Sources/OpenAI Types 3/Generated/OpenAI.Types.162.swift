public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSIPTrunk: Hashable, Sendable, JSON.Coded {
        public var providerUrl: String
        public var auth: OpenAI.LiveSIPTrunkAuth
        public var callerNumber: String
        public var audioCodecPreferences: [String]?

        public init(providerUrl: String, auth: OpenAI.LiveSIPTrunkAuth, callerNumber: String, audioCodecPreferences: [String]? = nil) {
            self.providerUrl = providerUrl
            self.auth = auth
            self.callerNumber = callerNumber
            self.audioCodecPreferences = audioCodecPreferences
        }
    }
}
