//
//  FieldType.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//


import Foundation

enum FieldType: String, CaseIterable, Equatable, Sendable {
    case text
    case email
    case select
    case textarea
    case checkbox
}
