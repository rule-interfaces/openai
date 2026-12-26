public import OpenAI_Types_1

extension OpenAI.Path.FineTuning {
    public struct FineTunedModelCheckpoint: Sendable {
        package let contract: OpenAIContracts.API
        package let fineTunedModelCheckpoint: String
    }
}

extension OpenAI.Path.FineTuning {
    public func fineTunedModelCheckpoint(_ fineTunedModelCheckpoint: String) -> OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
        .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint)
    }
}
