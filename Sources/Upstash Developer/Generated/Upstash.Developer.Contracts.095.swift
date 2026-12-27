public import Upstash_Developer_Types

extension Upstash.Developer.Path {
    public struct Team: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path {
    public var team: Upstash.Developer.Path.Team { .init(contract: contract) }
}

extension Upstash.Developer.Path.Team {
    public func create(teamName: String, copyCc: Bool) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Team {
        try await self.contract.team.create(UpstashDeveloperContracts.API.Team.Request.Create(teamName: teamName, copyCc: copyCc))
    }
}
