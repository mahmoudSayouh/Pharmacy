//
//  PharmacyApp.swift
//  Pharmacy
//
//  Created by ماك on 28/03/2025.
//

import SwiftUI
@main
struct PharmacyApp: App {
    @StateObject var manager = AddressManager()
    @StateObject var cartmanger = CartManger()
    @StateObject var favoriteManager = FavoritManger()

    var body: some Scene {
        WindowGroup {
            SwiftUIView()
                .environmentObject(cartmanger)
                .environmentObject(favoriteManager)
                .environmentObject(manager)// أو أي صفحة البداية
             // ✅ لازم دي
        }
    }
}
