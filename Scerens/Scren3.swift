    //
    //  Scren3.swift
    //  Pharmacy
    //
    //  Created by ماك on 28/03/2025.
    //

    import SwiftUI

    struct Sceren3: View {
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
                                 .offset(y: -UIScreen.main.bounds.width * 0.5)
                         }
                         .frame(maxWidth: .infinity)
                         .frame(height: UIScreen.main.bounds.height * 0.5)
                         .offset(y: UIScreen.main.bounds.height * 0.25)
                VStack(spacing: 22.0){
                    Spacer()
                    HStack{
                    }
                    Spacer()
                    Image("3")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 320, height: 237 , alignment: .top )
                        .padding()
                    Spacer()
                    Spacer()
                    Text("Fast & Secure Delivery")
                        .font(Font.system(size: 24))
                        .fontWeight(.medium)
                        .padding(.top, 71.0)
                        .foregroundStyle(.white)
                        
                    Text("We deliver wherever you are! Multiple payment options a n d medicine reminders.")
                        
                        .fontWeight(.medium)
                        .multilineTextAlignment(/*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/)
                        .lineLimit(2)
                        .foregroundStyle(.white)
                        
                        
                   
                    Spacer()
                  
                        Button {
                            withAnimation {
                                Indexx = 3
                            }
                        } label: {
                            Text("Get Started")
                                .font(.title)
                                .fontWeight(.medium)
                                .foregroundColor(.black)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.white.opacity(0.8))
                                .cornerRadius(20)
                        
                        .padding()
                    }

                }// Vstack1
                
                .padding()

                
            }
            
        }// Zs
            
    }

    #Preview {
        Sceren3(Indexx: OnbordView(Indexx: 2).$Indexx)
    }
