    //
    //  Scren1.swift
    //  Pharmacy
    //
    //  Created by ماك on 28/03/2025.
    //

    import SwiftUI

    struct Sceren1: View {
        @Binding var Indexx: Int
        var body: some View {
            ZStack {
                // 1. الخلفية البيضاء للشاشة
                         Color.white
                             .edgesIgnoringSafeArea(.all)
                         
                         // 2. المستطيل الأخضر مع القطع الدائري
                         ZStack(alignment: .top) {
                             // المستطيل الأخضر
                             Color.green
                                 .frame(height: UIScreen.main.bounds.height * 0.65)
                             
                             // الدائرة البيضاء التي ستستخدم كماسك
                             Circle()
                                 .fill(Color.white)
                                 .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.width)
                                 .offset(y: -UIScreen.main.bounds.width * 0.57)
                         }
                         .frame(maxWidth: .infinity)
                         .frame(height: UIScreen.main.bounds.height * 0.5)
                         .offset(y: UIScreen.main.bounds.height * 0.25)
                VStack(spacing: 22.0){
                    Spacer()
                    HStack{
                        Text("Welcome")
                            .font(.largeTitle)
                            .fontWeight(.medium)
                            .foregroundStyle(.green)
                        
                        Image(systemName: "hands.sparkles")
                            .font(.largeTitle)
                            .fontWeight(.medium)
                            .foregroundStyle(.yellow)
                    }
                    Spacer()
                    Image("1")
                        .resizable()
                        .scaledToFit()
                        
                        .padding()
                    Spacer()
                    Spacer()
                    Text("Everything You Need in One Place!")
                        .font(Font.system(size: 24))
                        .fontWeight(.medium)
                        .foregroundStyle(.white)
                        
                    Text("Order your medicines and health products easily, and get them delivered fast.")
                        
                        .fontWeight(.medium)
                        .multilineTextAlignment(/*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/)
                        .lineLimit(2)
                        .foregroundStyle(.white)
                        
                        
                   
                    Spacer()
                    
                    Button {
                        // عملت هنا انيمشن علشان يبقي في slide ناعم
                        withAnimation {
                            Indexx = 1
                        }
                    } label: {
                        Text("Continue")
                            .font(.title)
                            .fontWeight(.medium)
                            .foregroundColor(.black)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(20)
                    }
                    .padding()
                }// Vstack1
                .padding()
                
                
            }
            
        }// Zs
            
    }

#Preview {
    // هنا عملنا state عادي
    PreviewWrapper()
}

struct PreviewWrapper: View {
    @State private var indexx = 0   // هنا قيمه مؤقتة للـ Preview
    
    var body: some View {
        Sceren1(Indexx: $indexx)   // نبعت الـ Binding
    }
}
