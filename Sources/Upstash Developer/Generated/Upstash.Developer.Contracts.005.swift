public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnableTls: EnableTls.Interface, Sendable {
        public protocol Interface {
            func update(id: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.EnableTls: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.EnableTls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/redis/enable-tls"
        \.id
    }
}
