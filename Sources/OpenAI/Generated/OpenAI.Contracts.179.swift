import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Agents.MemoryStores.Item {
    public struct Note: Sendable {
        package let contract: OpenAIContracts.API
        package let storeId: String
        package let noteId: String
    }
}

extension OpenAI.Path.Agents.MemoryStores.Item {
    public func note(_ noteId: String) -> OpenAI.Path.Agents.MemoryStores.Item.Note { .init(contract: contract, storeId: storeId, noteId: noteId) }
}

extension OpenAI.Path.Agents.MemoryStores.Item.Note {
    public func get() async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource { try await self.contract.agents.memoryStores.notes.get(storeId: self.storeId, noteId: self.noteId) }

    public func update(content: String, expectedRevision: Int64) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource {
        try await self.contract.agents.memoryStores.notes.update(
            storeId: self.storeId,
            noteId: self.noteId,
            OpenAIContracts4.Agents.MemoryStores.Notes.Request.Update(content: content, expectedRevision: expectedRevision)
        )
    }

    public func delete(expectedRevision: Int64) async throws(OpenAI.Failure) -> OpenAI.DeletedMemoryResource {
        try await self.contract.agents.memoryStores.notes.delete(
            storeId: self.storeId,
            noteId: self.noteId,
            OpenAIContracts4.Agents.MemoryStores.Notes.Request.DeleteQuery(expectedRevision: expectedRevision)
        )
    }
}
