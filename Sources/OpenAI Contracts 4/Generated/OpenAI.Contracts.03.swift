public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Safety: Safety.Interface, Sendable {
        public protocol Interface {
            var casesValue: OpenAIContracts4.Safety.CasesValue { get }
            var alerts: OpenAIContracts4.Safety.Alerts { get }
        }
    }
}

extension OpenAIContracts4.Safety: HTTP.Interface {}
