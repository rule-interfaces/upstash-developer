public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MoveToTeam: MoveToTeam.Interface, Sendable {
        public protocol Interface {
            func create(_ request: UpstashDeveloperContracts.API.Redis.MoveToTeam.Request.Create) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.MoveToTeam: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.MoveToTeam.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/redis/move-to-team"
        HTTP.Body.json(UpstashDeveloperContracts.API.Redis.MoveToTeam.Request.Create.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.MoveToTeam {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.MoveToTeam.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var teamId: String
        public var databaseId: String

        public init(teamId: String, databaseId: String) {
            self.teamId = teamId
            self.databaseId = databaseId
        }
    }
}
