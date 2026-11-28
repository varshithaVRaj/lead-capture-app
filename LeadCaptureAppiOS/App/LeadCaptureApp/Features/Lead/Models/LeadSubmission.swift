//
//  LeadSubmission.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

/// A display-ready snapshot of a successful submission, built from the form config.
struct LeadSubmission: Equatable, Sendable {

    struct Row: Identifiable, Equatable, Sendable {
        let id: String      // field name
        let label: String
        let value: String
    }

    let rows: [Row]
}
