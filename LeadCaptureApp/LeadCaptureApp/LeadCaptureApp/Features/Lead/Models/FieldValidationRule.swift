//
//  FieldValidationRule.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

enum FieldValidationRule: Equatable, Sendable {

    case required
    case validEmail
    case exactDigitCount(Int)
    case maxLength(Int)

}
