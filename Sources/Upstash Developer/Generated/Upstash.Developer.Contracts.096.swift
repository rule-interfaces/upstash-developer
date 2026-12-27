public import Upstash_Developer_Types

extension Upstash.Developer.Path.Team {
    public struct Item: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
    }
}

extension Upstash.Developer.Path.Team {
    public func callAsFunction(_ id: String) -> Upstash.Developer.Path.Team.Item { .init(contract: contract, id: id) }
}

extension Upstash.Developer.Path.Team.Item {
    public func delete() async throws(Upstash.Developer.Failure) -> String { try await self.contract.team.delete(id: self.id) }
}
