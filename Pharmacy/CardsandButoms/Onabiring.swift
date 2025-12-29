//
//  Onabiring.swift
//  Pharmacy
//
//  Created by ماك on 29/03/2025.
//

import Foundation
import SwiftUI
// علشان اعمل علاقه معي اول ٣ صفحات
struct OnbordView: View {
    @State var Indexx: Int

    var body: some View {
        
        TabView(selection : $Indexx) {
            Sceren1(Indexx :$Indexx).tag(0)
            
            Sceren2(Indexx :$Indexx).tag(1)
            
            Sceren3(Indexx :$Indexx).tag(2)
            
            login1(Indexx :$Indexx, model: products[0]).tag(3)
            
            login2(Indexx :$Indexx).tag(4)
            
        
    }
//            CustomIndicatorView(total: 6, currentIndex: Indexx)
//            Spacer()
         .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
         .ignoresSafeArea()
         
        
        .ignoresSafeArea()
    }
}

