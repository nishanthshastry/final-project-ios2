//
//  TabItem.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI

struct TabItem: Identifiable {
    var id = UUID()
    var icon: String
    var label: String
    var view: AnyView
}
