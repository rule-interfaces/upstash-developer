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

extension UpstashDeveloperContracts.API.Qstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery) async throws(Upstash.Developer.Failure) -> Upstash.Developer.QStashStats
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.Stats: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/qstash/stats"
        \.id
        HTTP.Query.form(UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery.self)
    }
}

extension UpstashDeveloperContracts.API.Qstash.Stats {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Qstash.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var period: UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery.Period?

        public init(period: UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery.Period? = nil) {
            self.period = period
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery.Period {
    public var description: String { rawValue }
}

extension UpstashDeveloperContracts.API.Qstash.Stats.Request.GetQuery {
    public enum Period: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1H = "1h"
        case _3H = "3h"
        case _12H = "12h"
        case _1D = "1d"
        case _3D = "3d"
        case _7D = "7d"
        case _30D = "30d"
    }
}
