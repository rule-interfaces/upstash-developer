public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            func create(_ request: UpstashDeveloperContracts.API.Team.Request.Create) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Team
            func delete(id: String) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Team: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Team.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/team"
        HTTP.Body.json(UpstashDeveloperContracts.API.Team.Request.Create.self)
    }
}

extension UpstashDeveloperContracts.API.Team.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/team"
        \.id
    }
}

extension UpstashDeveloperContracts.API.Team {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Team.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var teamName: String
        public var copyCc: Bool

        public init(teamName: String, copyCc: Bool) {
            self.teamName = teamName
            self.copyCc = copyCc
        }
    }
}
