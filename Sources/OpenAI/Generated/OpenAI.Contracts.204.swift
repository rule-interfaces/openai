extension OpenAI.Path {
    public struct Response: Sendable {
        let contract: OpenAI.API
        let responseId: String
        public var inputItems: OpenAI.Path.Response.InputItems { .init(contract: contract, responseId: responseId) }
        public func getBeta(_ query: OpenAI.API.Responses.Request.GetBetaQuery, _ headers: OpenAI.API.Responses.Request.GetBetaHeaders) async throws(OpenAI.Failure) -> OpenAI.BetaResponse {
            try await self.contract.responses.getBeta(responseId: self.responseId, query, headers)
        }
        public func deleteBeta(openaiBeta: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.API.Responses.Reply.DeleteBeta {
            try await self.contract.responses.deleteBeta(responseId: self.responseId, OpenAI.API.Responses.Request.DeleteBetaHeaders(openaiBeta: openaiBeta))
        }
        public func cancelBeta(openaiBeta: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.BetaResponse {
            try await self.contract.responses.cancelBeta(responseId: self.responseId, OpenAI.API.Responses.Request.CancelBetaHeaders(openaiBeta: openaiBeta))
        }
        public func get(
            include: [OpenAI.API.Responses.Request.GetQuery.Include]? = nil,
            stream: Bool? = nil,
            startingAfter: Int64? = nil,
            includeObfuscation: Bool? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.Response {
            try await self.contract.responses.get(
                responseId: self.responseId,
                OpenAI.API.Responses.Request.GetQuery(include: include, stream: stream, startingAfter: startingAfter, includeObfuscation: includeObfuscation)
            )
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.API.Responses.Reply.Delete { try await self.contract.responses.delete(responseId: self.responseId) }
        public func cancel() async throws(OpenAI.Failure) -> OpenAI.Response { try await self.contract.responses.cancel(responseId: self.responseId) }

        public struct InputItems: Sendable {
            let contract: OpenAI.API
            let responseId: String
            public func listBeta(
                _ query: OpenAI.API.Responses.InputItems.Request.ListBetaQuery,
                _ headers: OpenAI.API.Responses.InputItems.Request.ListBetaHeaders
            ) async throws(OpenAI.Failure) -> OpenAI.BetaResponseItemList { try await self.contract.responses.inputItems.listBeta(responseId: self.responseId, query, headers) }
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Responses.InputItems.Request.ListQuery.Order? = nil,
                after: String? = nil,
                include: [OpenAI.API.Responses.InputItems.Request.ListQuery.Include]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ResponseItemList {
                try await self.contract.responses.inputItems.list(
                    responseId: self.responseId,
                    OpenAI.API.Responses.InputItems.Request.ListQuery(limit: limit, order: order, after: after, include: include)
                )
            }
        }
    }
}
