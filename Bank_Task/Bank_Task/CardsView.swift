//
//  CardsView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import Foundation
import SwiftUI

struct CardsView: View {

    var body: some View {

        NavigationStack {

            ContentUnavailableView(
                "Cards",
                systemImage: "creditcard",
                description: Text(
                    "Card management is coming soon."
                )
            )
            .navigationTitle("Cards")
        }
    }
}
