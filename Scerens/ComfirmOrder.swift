import SwiftUI

struct ComfirmOrder: View {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var carmanger: CartManger
    
    @State private var showCustomAlert = false
    
    var model: Pruduct
    
    var body: some View {
        NavigationStack {
            ZStack { // علشان الـ Alert يطلع فوق كل المحتوى
                
                VStack {
                    // الهيدر
                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "lessthan")
                                .bold()
                                .foregroundStyle(.white)
                                .padding()
                        }
                        
                        Spacer()
                        
                        Text("Comfirm Order")
                            .bold()
                            .foregroundStyle(.white)
                            .font(.title)
                            .padding()
                        
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: 90, alignment: .center)
                    .background(.green)
                    
                    // المحتوى
                    ScrollView {
                        VStack(alignment: .center) {
                            
                            if carmanger.products.count > 0 {
                                
                                // مكان التوصيل
                                HStack {
                                    Image(systemName: "mappin.and.ellipse")
                                        .resizable()
                                        .frame(width: 40, height: 40)
                                        .foregroundStyle(.red)
                                        .padding()
                                    
                                    VStack {
                                        Text("Delivery Place")
                                            .bold()
                                        
                                        Text("Abdelaziz Street")
                                            .font(.caption)
                                            .foregroundStyle(.gray)
                                    }
                                    Spacer()
                                }
                                .padding()
                                .frame(width: 370, height: 80)
                                .background(Color.gray.opacity(0.09))
                                .cornerRadius(10)
                                
                                // عنوان السلة
                                HStack {
                                    Text("Shopping Cart Details")
                                        .foregroundStyle(.green)
                                        .font(.title2)
                                    Spacer()
                                }
                                .padding()
                                
                                // تفاصيل المنتجات
                                ForEach(carmanger.products, id: \.id) { prodct in
                                    Cart_Row_Detils(model: prodct)
                                }
                                
                                // السعر
                                HStack {
                                    Text("Price")
                                        .foregroundStyle(.green)
                                        .font(.title2)
                                    Spacer()
                                }
                                .padding()
                                
                                VStack(spacing: 10) {
                                    HStack {
                                        Text("Product")
                                            .fontWeight(.medium)
                                        Spacer()
                                        Text("\(carmanger.total)")
                                            .font(.title3)
                                            .bold()
                                            .foregroundStyle(.green)
                                    }
                                    
                                    HStack {
                                        Text("Delivery")
                                            .fontWeight(.medium)
                                        Spacer()
                                        Text("10")
                                            .font(.title3)
                                            .bold()
                                            .foregroundStyle(.green)
                                    }
                                    
                                    HStack {
                                        Text("Total")
                                            .fontWeight(.medium)
                                        Spacer()
                                        Text("\(carmanger.total + 10)")
                                            .font(.title3)
                                            .bold()
                                            .foregroundStyle(.red)
                                    }
                                }
                                .padding(.horizontal)
                                .frame(width: 370, height: 140)
                                .background(Color.gray.opacity(0.09))
                                .cornerRadius(10)
                                
                                // زر الإكمال
                                Button {
                                    showCustomAlert = true
                                } label: {
                                    Text("Complete")
                                        .font(.title2)
                                        .foregroundColor(.white)
                                        .frame(width: 150, height: 45)
                                        .background(
                                            RoundedRectangle(cornerRadius: 9)
                                                .fill(Color.green)
                                        )
                                }
                                
                            } else {
                                Text("No item in cart")
                                    .font(.title3)
                            }
                        }
                    }
                }
                
                // الـ Alert المخصص
                if showCustomAlert {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                    
                    VStack {
                        Image("16")
                            .resizable()
                            .frame(width: 70, height: 70)
                            .foregroundColor(.yellow)
                            .padding(.top, 8)
                        
                        Text("Process completed")
                            .foregroundStyle(.green)
                            .font(.headline)
                        
                        Text("successfully")
                            .foregroundStyle(.green)
                            .font(.headline)
                            .offset(x: 3)
                    }
                    .frame(width: 240, height: 200)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(radius: 10)
                }
            }
            .animation(.easeInOut, value: showCustomAlert)
        }
    }
}

#Preview {
    ComfirmOrder(model: products[0])
        .environmentObject(CartManger())
}
