public import Upstash_Developer_Types

extension Upstash.Developer.Path {
    public struct TeamStep: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let teamId: String
    }
}

extension Upstash.Developer.Path {
    public func team(_ teamId: String) -> Upstash.Developer.Path.TeamStep { .init(contract: contract, teamId: teamId) }
}

extension Upstash.Developer.Path.TeamStep {
    public func members() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.TeamMember] { try await self.contract.teams.members(teamId: self.teamId) }
}
