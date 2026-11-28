//
//  AppTypography.swift
//  DesignSystem
//
//  Created by Varshitha VRaj on 28/11/26.
//



import SwiftUI

public enum AppTypography {
    public static let largeTitle = Font.system(size: 28, weight: .bold)
    public static let title = Font.system(size: 22, weight: .semibold)
    public static let subtitle = Font.system(size: 16, weight: .medium)

    public static let body = Font.system(size: 16, weight: .regular)
    public static let fieldLabel = Font.system(size: 14, weight: .semibold)
    public static let caption = Font.system(size: 12, weight: .regular)
    public static let error = Font.system(size: 12, weight: .medium)
}
