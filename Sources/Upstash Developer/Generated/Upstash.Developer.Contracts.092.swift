public import Upstash_Developer_Types

extension Upstash.Developer.Path {
    public struct Teams: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path {
    public var teams: Upstash.Developer.Path.Teams { .init(contract: contract) }
}

extension Upstash.Developer.Path.Teams {
    public func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.Team] { try await self.contract.teams.list() }
}
