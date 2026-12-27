public import Upstash_Developer

extension Upstash.Developer.API {
    public enum Laws {}
}

extension Upstash.Developer.API.Laws {
    public static func reads(_ call: Upstash.Developer.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Upstash.Developer.API.router)
    }
}
