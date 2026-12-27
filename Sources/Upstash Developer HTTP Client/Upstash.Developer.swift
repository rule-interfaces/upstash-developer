#if HTTPClient
    public import Email
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7617
    public import IETF_RFC_9110
    public import Upstash_Developer

    extension Upstash.Developer {
        public static var origin: IETF.RFC.`3986`.URI { .init(unchecked: "https://api.upstash.com") }

        public static func client(
            email: Email.Address,
            key: Upstash.Developer.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let basic: IETF.RFC.`7617`.Basic
            do throws(IETF.RFC.`7617`.Basic.Error) {
                basic = try IETF.RFC.`7617`.Basic(userID: email.address, password: key.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(origin).basic(basic)
        }
    }
#endif
