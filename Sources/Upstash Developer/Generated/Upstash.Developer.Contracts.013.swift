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
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: UpstashDeveloperContracts.API.Redis.Stats.Request.GetQuery) async throws(Upstash.Developer.Failure) -> Upstash.Developer.DatabaseStats
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Stats: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/redis/stats"
        \.id
        HTTP.Query.form(UpstashDeveloperContracts.API.Redis.Stats.Request.GetQuery.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.Stats {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var period: String?

        public init(period: String? = nil) {
            self.period = period
        }
    }
}
