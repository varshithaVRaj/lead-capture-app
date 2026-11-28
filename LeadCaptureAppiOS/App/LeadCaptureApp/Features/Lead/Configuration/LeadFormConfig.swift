//
//  LeadFormConfig.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import Foundation

struct LeadFormConfig: Sendable {

    let fields: [FieldConfig]

    init(fields: [FieldConfig]) {
        self.fields = fields
    }
}
