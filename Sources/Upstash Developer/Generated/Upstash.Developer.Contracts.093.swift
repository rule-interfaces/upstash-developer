public import Upstash_Developer_Types

extension Upstash.Developer.Path.Teams {
    public struct Member: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Teams {
    public var member: Upstash.Developer.Path.Teams.Member { .init(contract: contract) }
}

extension Upstash.Developer.Path.Teams.Member {
    public func create(
        teamId: String,
        memberEmail: String,
        memberRole: UpstashDeveloperContracts.API.Teams.Member.Request.Create.MemberRole
    ) async throws(Upstash.Developer.Failure) -> Upstash.Developer.TeamMember {
        try await self.contract.teams.member.create(UpstashDeveloperContracts.API.Teams.Member.Request.Create(teamId: teamId, memberEmail: memberEmail, memberRole: memberRole))
    }

    public func delete(teamId: String, memberEmail: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.teams.member.delete(UpstashDeveloperContracts.API.Teams.Member.Request.Delete(teamId: teamId, memberEmail: memberEmail))
    }
}
