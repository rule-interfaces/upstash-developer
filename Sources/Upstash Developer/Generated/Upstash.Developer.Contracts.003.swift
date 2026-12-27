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
    public struct Rename: Rename.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ request: UpstashDeveloperContracts.API.Redis.Rename.Request.Update) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Rename: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.Rename.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/redis/rename"
        \.id
        HTTP.Body.json(UpstashDeveloperContracts.API.Redis.Rename.Request.Update.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.Rename {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.Rename.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
