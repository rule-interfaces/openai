extension OpenAI.Path {
    public struct Safety: Sendable {
        let contract: OpenAI.API
        public var cases: OpenAI.Path.Safety.Cases { .init(contract: contract) }
        public var alerts: OpenAI.Path.Safety.Alerts { .init(contract: contract) }

        public struct Cases: Sendable {
            let contract: OpenAI.API
            public func callAsFunction(_ id: String) -> OpenAI.Path.Safety.Cases.Item { .init(contract: contract, id: id) }

            public struct Item: Sendable {
                let contract: OpenAI.API
                let id: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.SafetyCaseResource { try await self.contract.safety.casesValue.get(id: self.id) }
            }
        }

        public struct Alerts: Sendable {
            let contract: OpenAI.API
            public func callAsFunction(_ id: String) -> OpenAI.Path.Safety.Alerts.Item { .init(contract: contract, id: id) }

            public struct Item: Sendable {
                let contract: OpenAI.API
                let id: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.SafetyAlertResource { try await self.contract.safety.alerts.get(id: self.id) }
            }
        }
    }
}
