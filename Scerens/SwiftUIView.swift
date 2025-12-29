//
//  SwiftUIView.swift
//  Pharmacy
//
//  Created by ماك on 23/08/2025.
//

import SwiftUI

struct SwiftUIView: View {
    @EnvironmentObject var favoriteManager: FavoritManger   // ✅ استدعاء المانجر

@AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @AppStorage("bosol") var bosol: Bool = true
    @StateObject var cartmanger = CartManger()   // ✅ هنا عرفنا نسخة

    @State private var selectedTabIndex = 0

    var body: some View {
        if bosol {
                 OnbordView(Indexx: 0)
                     .environmentObject(cartmanger)
                     .environmentObject(favoriteManager)
            
             } else {
                 if isLoggedIn {
                     Tapabar(model: products[0])
                         .environmentObject(cartmanger)
                     
                 } else {
                     OnbordView(Indexx: 0)
                         .environmentObject(cartmanger)
                 }
                 }
                     
                 }
}

#Preview {
    SwiftUIView()
}
