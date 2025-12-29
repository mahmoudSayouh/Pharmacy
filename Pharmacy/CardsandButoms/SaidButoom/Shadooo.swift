//
//  Shadooo.swift
//  Pharmacy
//
//  Created by ماك on 20/08/2025.
//

import SwiftUI

struct Shadooo: View {
    @Binding var isShoww: Bool
    var body: some View {
        ZStack{
            if isShoww {
               Rectangle()
                    .opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {isShoww.toggle()
                    }
                 HStack{
                     VStack(alignment: .leading, spacing: 35){
                         MainnSaidButom()
                         Spacer()

                    }
                     .frame(width: 300)
                     .background(.white)
                        Spacer()
                }
            }
        }
    }
}

#Preview {
    Shadooo(isShoww: .constant(true))
}
