import SwiftUI

struct Medesin: View {
    @StateObject var cartmanger = CartManger()
    var model: Pruduct
    @State private var showCart = false
    @EnvironmentObject var favoriteManager: FavoritManger
    @State private var availablePoints = 16
    @State private var applyPoints = false
    
    var columns = [
        GridItem(.adaptive(minimum: 135), spacing: 0)
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            
            // ✅ الهيدر الأخضر
            ZStack {
                Color.green
                    .ignoresSafeArea(edges: .top)
                    .frame(height: 90)
                
                HStack {
                    Spacer()
                    
                    Text("Medesin")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    NavigationLink {
                        cartView(model: products[0]) // 👈 الأفضل تخليه Cart عام مش مرتبط بـ model واحد
                            .environmentObject(cartmanger)
                            .navigationBarBackButtonHidden(false)
                    } label: {
                        CartButom(numberOfProducts: cartmanger.products.count)
                            .foregroundStyle(.white)
                    }
                }
                .padding(.horizontal)
            }
            
            // ✅ المحتوى
            ScrollView(.vertical, showsIndicators: false) {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(products) { product in
                        NavigationLink {
                            MedesinDetils(model: product)
                                .environmentObject(cartmanger)
                                .environmentObject(favoriteManager)
                                .navigationBarBackButtonHidden(false)
                        } label: {
                            MainProducts(model: product)
                                .environmentObject(cartmanger)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Medicines")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    Medesin(model: products[1])
        .environmentObject(CartManger())
        .environmentObject(FavoritManger())
}
