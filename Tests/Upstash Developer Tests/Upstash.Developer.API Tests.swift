import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing
import Upstash_Developer
import Upstash_Developer_Test_Support

@Suite struct `Upstash.Developer.API Tests` {}

extension `Upstash.Developer.API Tests` {
    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Upstash.Developer.Path {
        Upstash.Developer.Path(
            Upstash.Developer.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        json.dictionary ?? [:]
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    @Test
    func `the examples of a database are read and written back`() throws {
        let example =
            #"{"database_id":"96ad0856-03b1-4ee7-9666-e81abd0349e1","database_name":"myredis","region":"global","port":6379,"creation_time":1752649602,"state":"active","tls":true,"budget":360,"primary_region":"us-east-1","all_members":["us-east-1"],"eviction":false,"auto_upgrade":false,"consistent":false,"daily_backup_enabled":false}"#
        let database = try Upstash.Developer.Database.coder.parse(json: Self.json(example))

        #expect(database.primaryRegion == .usEast1)
        #expect(database.port == 6379)
        #expect(try Self.members(Upstash.Developer.Database.coder.json(database)) == Self.members(Self.json(example)))
    }

    @Test
    func `the reply of a list of databases is read`() async throws {
        let upstash = Self.answering(.ok, #"[{"database_id":"96ad0856","database_name":"myredis"}]"#)
        let databases = try await upstash.redis.databases.list()

        #expect(databases.map(\.databaseName) == ["myredis"])
    }

    @Test
    func `a refusal keeps the status and the words Upstash sent`() async throws {
        let upstash = Self.answering(.notFound, #""QStash user not found""#)

        await #expect(throws: Upstash.Developer.Failure.refused(.notFound, reason: "QStash user not found")) {
            _ = try await upstash.qstash.user("id").get()
        }
    }
}
