#if HTTPClient
    import Byte
    import Email
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Upstash_Developer
    import Upstash_Developer_HTTP_Client

    @Suite struct `Upstash.Developer Tests` {}

    extension `Upstash.Developer Tests` {
        @Test
        func `the client sends a whole request, signed in with the address and the key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"team_id":"95849b27","team_name":"test_team_name","copy_cc":true}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Upstash.Developer.client(email: try Email.Address("user@example.com"), key: "key", over: network)
            let team = try await Upstash.Developer.Path(Upstash.Developer.API(over: client)).team.create(teamName: "test_team_name", copyCc: true)
            let request = try #require(asked.withLock { $0.first })

            #expect(team.teamId == "95849b27")
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.upstash.com/v2/team")
            #expect(request.headers[.authorization].map(\.text) == ["Basic dXNlckBleGFtcGxlLmNvbTprZXk="])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"team_name":"test_team_name","copy_cc":true}"#)
        }
    }
#endif
