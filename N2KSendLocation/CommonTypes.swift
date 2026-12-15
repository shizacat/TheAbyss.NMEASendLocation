//
//  CommonTypes.swift
//  N2KSendLocation
//
//  Created by Alexey Matveev on 03.08.2025.
//

import Foundation

public enum HeadingType: String, CaseIterable {
    case magnetic = "magnetic"
    case `true` = "true"
}

public enum NMEALineEnding: String, CaseIterable {
    case crlf = "crlf"
    case lf = "lf"

    public var terminator: String {
        switch self {
        case .crlf:
            return "\r\n"
        case .lf:
            return "\n"
        }
    }
}

public enum NMEAFormatter {
    public static func checksum(for body: String) -> UInt8 {
        body.utf8.reduce(0) { $0 ^ $1 }
    }

    public static func formatSentence(_ body: String, lineEnding: NMEALineEnding = .crlf) -> String {
        let sum = checksum(for: body)
        return "$\(body)*\(String(format: "%02X", sum))\(lineEnding.terminator)"
    }
}
