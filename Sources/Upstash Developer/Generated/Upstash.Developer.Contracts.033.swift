public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Qstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.QStashUser]
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.Users: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/qstash/users"
    }
}
