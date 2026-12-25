//
//  Bank_TaskApp.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import SwiftUI

@main
struct Bank_TaskApp: App {
    
    private let rootVM:RootViewModel
    
    @AppStorage("isDarkMode")
        private var isDarkMode = false
    
    init() {
        self.rootVM = RootViewModel()
    }
    
    var body: some Scene {
        WindowGroup {
            RootView(root: self.rootVM)
                .preferredColorScheme(
                isDarkMode ? .dark : .light
            )
        }
    }
}
