//
//  LeadSubmission.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

struct LeadSubmission: Equatable, Sendable {

    let values: LeadFormValues

    var fullName: String {
        values.value(for: "fullName")
    }

    var email: String {
        values.value(for: "email")
    }

    var leadType: String {
        values.value(for: "leadType")
    }

    var companyName: String {
        values.value(for: "companyName")
    }

    var phone: String {
        values.value(for: "phone")
    }

    var notes: String {
        values.value(for: "notes")
    }
}
