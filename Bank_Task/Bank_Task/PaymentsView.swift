//
//  PaymentsView.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 25/12/26.
//

import SwiftUI

struct PaymentsView: View {

    var body: some View {

        NavigationStack {

            ContentUnavailableView(
                "Payments",
                systemImage: "arrow.left.arrow.right",
                description: Text(
                    "Payment services are coming soon."
                )
            )
            .navigationTitle("Payments")
        }
    }
}
