//
//  ContentView.swift
//  Pharmacy
//
//  Created by ماك on 28/03/2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var favoriteManager: FavoritManger   // ✅ استدعاء المانجر
    @StateObject var manager = AddressManager()
    @EnvironmentObject var cartmanger: CartManger
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @State private var indexx: Int = 0
    
    @State private var selectedTabIndex = 0

    var model: Pruduct
    
    var body: some View {
        Group {
            if isLoggedIn {
                Tapabar(model: products[1])
            } else {
                OnbordView(Indexx: indexx)
            }
        }
        .environmentObject(cartmanger) // ✅ دلوقتي مظبوطة
        .environmentObject(favoriteManager)
        .environmentObject(manager) // مظبوطة
    }
}

#Preview {
    ContentView(model: products[1])
        .environmentObject(CartManger())
        .environmentObject(FavoritManger())
        .environmentObject(AddressManager())
}
