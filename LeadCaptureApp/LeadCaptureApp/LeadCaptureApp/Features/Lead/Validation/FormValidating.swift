//
//  FormValidating.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

protocol FormValidating: Sendable {

    func validate(
        config: LeadFormConfig,
        values: LeadFormValues
    ) -> [String: String]
}
