public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var member: UpstashDeveloperContracts.API.Teams.Member { get }
            func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.Team]
            func members(teamId: String) async throws(Upstash.Developer.Failure) -> [Upstash.Developer.TeamMember]
        }
    }
}

extension UpstashDeveloperContracts.API.Teams: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Teams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/teams"
    }
}

extension UpstashDeveloperContracts.API.Teams.Members: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/teams"
        \.teamId
    }
}
