//
//  LeadFormLayout.swift
//  LeadCaptureApp
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI
import DesignSystem

struct LeadFormLayout<Content: View>: View {

    let fields: [FieldConfig]
    let availableWidth: CGFloat
    let content: (FieldConfig) -> Content

    private var isTwoColumn: Bool {
        availableWidth >= LayoutConstants.twoColumnBreakpoint
    }

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.fieldSpacing) {
            if isTwoColumn {
                ForEach(rows.indices, id: \.self) { index in
                    let row = rows[index]
                    HStack(alignment: .top, spacing: AppSpacing.fieldSpacing) {
                        ForEach(row) { field in
                            content(field)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        // Keeps a lone half-width field at half width
                        if row.count == 1, row[0].span == .half {
                            Color.clear.frame(maxWidth: .infinity, maxHeight: 0)
                        }
                    }
                }
            } else {
                ForEach(fields) { field in
                    content(field)
                }
            }
        }
    }

    /// Groups fields into rows: two half-width fields per row, full-width fields alone.
    private var rows: [[FieldConfig]] {
        var result: [[FieldConfig]] = []
        var pending: [FieldConfig] = []

        for field in fields {
            if field.span == .full {
                if !pending.isEmpty { result.append(pending); pending = [] }
                result.append([field])
            } else {
                pending.append(field)
                if pending.count == 2 { result.append(pending); pending = [] }
            }
        }
        if !pending.isEmpty { result.append(pending) }
        return result
    }
}
