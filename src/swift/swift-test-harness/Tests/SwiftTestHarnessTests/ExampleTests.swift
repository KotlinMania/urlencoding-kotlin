#if canImport(Testing)
import Testing
import Urlencoding

@Suite("Urlencoding Swift Export Tests")
struct UrlencodingExampleExportTests {
    @Test("Urlencoding swift module imported cleanly")
    func testSwiftModuleLoads() throws {
        #expect(enc.encode(data: "this that") == "this%20that")
    }
}
#elseif canImport(XCTest)
import XCTest
import Urlencoding

final class UrlencodingExampleExportTests: XCTestCase {
    func testSwiftModuleLoads() throws {
        XCTAssertEqual(enc.encode(data: "this that"), "this%20that")
    }
}
#endif
