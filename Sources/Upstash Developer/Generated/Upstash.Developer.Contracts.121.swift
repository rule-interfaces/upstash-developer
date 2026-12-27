public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct MoveToTeam: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var moveToTeam: Upstash.Developer.Path.Qstash.MoveToTeam { .init(contract: contract) }
}

extension Upstash.Developer.Path.Qstash.MoveToTeam {
    public func create(qstashId: String, targetTeamId: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.qstash.moveToTeam.create(UpstashDeveloperContracts.API.Qstash.MoveToTeam.Request.Create(qstashId: qstashId, targetTeamId: targetTeamId))
    }
}
