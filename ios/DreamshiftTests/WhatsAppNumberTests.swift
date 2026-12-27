import XCTest
@testable import Dreamshift

/// WhatsApp's number rule (web/WhatsApp.tsx waNumber): the own-number check of the guided steps compares these.
final class WhatsAppNumberTests: XCTestCase {
    func testNumbers() {
        XCTAssertEqual(WhatsAppWords.number("+1 555 0100"), "15550100")
        XCTAssertEqual(WhatsAppWords.number("001 555 0100"), "15550100")
        XCTAssertEqual(WhatsAppWords.number("(+1) 555-0100"), "15550100")
        XCTAssertEqual(WhatsAppWords.number("+44 07700 900123"), "447700900123") // private-scan: allow Ofcom's number for fiction
        XCTAssertEqual(WhatsAppWords.number("+49 (0) 170 0000000"), "491700000000") // private-scan: allow made-up number
        XCTAssertEqual(WhatsAppWords.number("+39 06 0000 0000"), "390600000000") // private-scan: allow made-up number
        XCTAssertNil(WhatsAppWords.number("0555 0100"))
        XCTAssertNil(WhatsAppWords.number("12345"))
        XCTAssertNil(WhatsAppWords.number(""))
    }
}
