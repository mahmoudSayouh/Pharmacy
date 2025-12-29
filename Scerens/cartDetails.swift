    //
    //  cartDetails.swift
    //  Pharmacy
    //
    //  Created by ماك on 21/07/2025.
    //

    import SwiftUI

struct cartView: View {
    // علشان يرجع لللصفحه الي قبلها
    
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var carmanger: CartManger
    var model: Pruduct
    
    var body: some View {
        HStack{
           
            Button {
                dismiss()
                
            } label: {
                Image(systemName: "lessthan")
                    .bold()
                    .foregroundStyle(.white)
                    .padding()
            }
           
            Spacer()
            Text("Shoping Cart ")
                .foregroundStyle(.white)
                .font(.title)
                .padding()
        Spacer()
        }
        .frame(maxWidth: .infinity,maxHeight: 90 ,alignment: .center)
        .background(.green)
    
     
            ScrollView{
                VStack{
                    if carmanger.products.count > 0{
                        HStack {
                            Text("Pain Relief Medications")
                                .font(.title2)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal)
                            Spacer()
                        }
                        ForEach(carmanger.products, id: \.id){
                            prodct in
                            
                            CartRow(model: prodct)
                            /// زود للفاتوده
                            Cart_Row_Detils(model: prodct)
                            
                        }
                        Spacer()
                        HStack{
                            VStack(spacing: 10){
                                Text("Available Points 16 ")
                                    .font(.title3)
                                    .foregroundColor(.green)
                                Text("Expris 22/07/2025")
                                    .foregroundStyle(.gray)
                                    .opacity(0.8)
                                
                                
                            }
                            Spacer()
                            Text("500 EL")
                                .font(.subheadline)
                                .padding()
                            
                        }
                        .padding()
                        
                        Divider()
                            .padding()
                        
                        Spacer()
                        
                        VStack(spacing: 15){
                            Text("Do you want apply this points now ?")
                                .font(.subheadline)
                            
                            Button {
                                ///
                            } label: {
                                Text("Apply Points")
                                    .frame(width: 170  , height:  60)
                                    .font(.title2)
                                    .bold()
                                    .foregroundColor(.white)
                                    .background(Color.yellow)
                                
                                    .cornerRadius(20)
                                    .padding()
                                
                            }.padding()
                            
                        }
                        .padding()
                        VStack(alignment: .center,spacing: 5,){
                            HStack (spacing: 20){
                                Text(" Suptaitle 3 Prodcts ")
                                    .font(.headline)
                                
                                Spacer()
                                Text(" \(carmanger.total )")
                                    .font(.title3)
                                    .bold()
                                    .foregroundStyle(.red)
                            }
                            HStack (spacing: 20){
                                Text("Dilvry")
                                    .font(.headline)
                                    .fontWeight(.light)
                                Spacer()
                                Text("10 EL")
                                    .font(.title3)
                                    .foregroundStyle(.green)
                            }
                            
                            
                        }
                        .padding()
                        .frame(width: 370, height: 75)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(10)
                        
                        Spacer()
                        HStack{
                            Button {
                                dismiss()
                            } label: {
                                Text("Continue Shopping")
                                    .font(.title2)
                                    .foregroundColor(.green)
                                    .frame(width: 190, height: 45)
                                    .background(
                                        RoundedRectangle(cornerRadius: 9)
                                            .stroke(Color.green, lineWidth: 1)
                                    )
                            }
                            Spacer()
                        
                            
                            NavigationLink{
                                ComfirmOrder(model: products[0])
                                .environmentObject( carmanger)
                                .navigationBarBackButtonHidden(true)
                            }  label:{
                                Text("Buy")
                                .font(.title2)
                                .foregroundColor(.white)
                                .frame(width: 150, height: 45)
                            .background(
                            RoundedRectangle(cornerRadius: 9)
                             .fill(Color.green)
                                                                  )
                            }
                            .buttonStyle(.plain)
                    
                            
                        }.padding()
                        
                     
                    }else {
                        Text("No item in cart")
                            .font(.title3)
                        
                    }
                    
                }
                
            }
        
    }
    
    
}
#Preview {
    cartView(  model: products[0])
        .environmentObject(CartManger())
}
  


//HStack {
//    Text("Pain Relief Medications ")
//        .font(.title)
//    Spacer()
//}
//.padding()
