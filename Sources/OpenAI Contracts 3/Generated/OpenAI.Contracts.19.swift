public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var edits: OpenAIContracts3.Images.Edits { get }
            var generations: OpenAIContracts3.Images.Generations { get }
            var variations: OpenAIContracts3.Images.Variations { get }
        }
    }
}

extension OpenAIContracts3.Images: HTTP.Interface {}
