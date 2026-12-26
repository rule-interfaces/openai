public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveClientConfigParam: Hashable, Sendable, JSON.Coded {
        public var dataChannel: OpenAI.LiveDataChannelConfigParam

        public init(dataChannel: OpenAI.LiveDataChannelConfigParam) {
            self.dataChannel = dataChannel
        }
    }
}
