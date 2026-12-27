public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traffic: Traffic.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: UpstashDeveloperContracts.API.Redis.Traffic.Request.GetQuery) async throws(Upstash.Developer.Failure) -> Upstash.Developer.DatabaseTraffic
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Traffic: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.Traffic.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/redis/traffic"
        \.id
        HTTP.Query.form(UpstashDeveloperContracts.API.Redis.Traffic.Request.GetQuery.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.Traffic {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.Traffic.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var period: String?

        public init(period: String? = nil) {
            self.period = period
        }
    }
}
