//
//  Tapabar.swift
//  Pharmacy
//
//  Created by ماك on 18/05/2025.
//

import SwiftUI

struct Tapabar: View {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    @EnvironmentObject var cartmanger: CartManger
    
    @State private var selectedTabIndex = 0
    
    var model: Pruduct
    
    init(model: Pruduct) {
        self.model = model
        
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .white
        appearance.shadowColor = UIColor.green  // الخط الأخضر فوق التاب بار
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        TabView {
            
            Tab("Home", systemImage: "house") {
               Home(model: model)
            }
            
            Tab("Categories", systemImage: "photo.badge.magnifyingglass") {
                Cateogry()
            }
                       
            Tab("Prescription ",systemImage: "note.text"){
                Prescription()
            }
            Tab("Cart",systemImage: "cart"){
                cartView(model: model)
            }
            Tab(" Profile" ,systemImage: "person.crop.circle"){
                Profile()
            }
        }
    }
}

#Preview {
    Tapabar(model: products[1])   // ✅ دلوقتي تمام
        .environmentObject(CartManger())
        .environmentObject(FavoritManger())
}
