import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing
import Upstash_Developer
import Upstash_Developer_Test_Support

@Suite struct `Upstash.Developer.API.Laws Tests` {}

extension `Upstash.Developer.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Upstash.Developer.API.Call = .team(.delete(.init(id: "95849b27")))
        let api = Upstash.Developer.API(sending: { request in
            guard request.target.reference == "/v2/team/95849b27" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #""OK""#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Upstash.Developer.API.router.request(for: call).target.reference == "/v2/team/95849b27")
        #expect(try Upstash.Developer.API.Laws.reads(call))
        #expect(try await Upstash.Developer.Path(api).team("95849b27").delete() == "OK")
    }
}
