//
//  N2KSendLocationTests.swift
//  N2KSendLocationTests
//
//  Created by Alexey Matveev on 03.08.2025.
//

import Testing
@testable import NmeaSendLocation

struct N2KSendLocationTests {

    @Test func defaultLineEndingIsCRLF() {
        let sentence = NMEAFormatter.formatSentence("GPHDT,123.456,T")
        let bytes = Array(sentence.utf8)

        #expect(sentence.hasPrefix("$GPHDT,123.456,T*"))
        #expect(bytes.suffix(2) == [0x0D, 0x0A])
    }

    @Test func explicitCRLFLineEnding() {
        let sentence = NMEAFormatter.formatSentence("GPRMC,123519,A,4807.038,N,01131.000,E,022.4,084.4,230394,003.1,W", lineEnding: .crlf)
        let bytes = Array(sentence.utf8)

        #expect(sentence == "$GPRMC,123519,A,4807.038,N,01131.000,E,022.4,084.4,230394,003.1,W*6A\r\n")
        #expect(bytes.suffix(2) == [0x0D, 0x0A])
    }

    @Test func explicitLFLineEnding() {
        let sentence = NMEAFormatter.formatSentence("GPRMC,123519,A,4807.038,N,01131.000,E,022.4,084.4,230394,003.1,W", lineEnding: .lf)
        let bytes = Array(sentence.utf8)

        #expect(sentence == "$GPRMC,123519,A,4807.038,N,01131.000,E,022.4,084.4,230394,003.1,W*6A\n")
        #expect(bytes.last == 0x0A)
        #expect(bytes.dropLast().last != 0x0D)
    }

    @Test func checksumUsesUppercaseTwoDigitHex() {
        // XOR of "A" (0x41) and "D" (0x44) is 0x05 -> "05"
        let sentence = NMEAFormatter.formatSentence("AD", lineEnding: .crlf)
        #expect(NMEAFormatter.checksum(for: "AD") == 0x05)
        #expect(sentence == "$AD*05\r\n")
    }

}
