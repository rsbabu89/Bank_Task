//
//  RootViewModel.swift
//  Bank_Task
//
//  Created by Suresh Babu Rajendran on 24/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class RootViewModel {
    
    private(set) var phase: Phase = .launching
    
    func changeScreen(screen: Phase){
        switch screen {
        case .launching:
            phase = .launching
         case .signedOut:
            phase = .signedOut
         case .signedIn:
            phase = .signedIn
         case .main:
           phase = .main
        }
    }
    
}

enum Phase: Equatable {
    case launching
    case signedOut
    case signedIn
    case main
}
