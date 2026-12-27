public import Upstash_Developer_Types

extension Upstash.Developer.Path.Search {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Search {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Search.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Search.Item {
    public func get() async throws(Upstash.Developer.Failure) -> Upstash.Developer.SearchIndex { try await self.contract.search.get(id: self.id) }

    public func delete() async throws(Upstash.Developer.Failure) -> String { try await self.contract.search.delete(id: self.id) }

    public func resetPassword() async throws(Upstash.Developer.Failure) -> String { try await self.contract.search.resetPassword(id: self.id) }

    public func transfer(targetAccount: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.search.transfer(id: self.id, UpstashDeveloperContracts.API.Search.Request.Transfer(targetAccount: targetAccount))
    }

    public func rename(name: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.search.rename(id: self.id, UpstashDeveloperContracts.API.Search.Request.Rename(name: name))
    }
}
