import SwiftUI
struct Favorit: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var favoriteManager: FavoritManger
    @State var bbos: Bool = false
    @Binding var isPresented1: Bool
    //    var model: Pruduct
    let columns = [GridItem(.adaptive(minimum: 160), spacing: 16)]
    
    var body: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.leading, 12)
                    .padding(.vertical, 8)
            }
            Spacer()
            Text("Favorit")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.white)
            Spacer()
        }
        .frame(height: 80)
        .background(.green)
        NavigationStack {
            
            VStack {
                // Header
              
                
                // Content
                if favoriteManager.favorites.isEmpty {
                    Text("No favorites yet ❤️")
                        .font(.headline)
                        .foregroundColor(.gray)
                } else {
                    ScrollView {
                        
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(favoriteManager.favorites) { product in
                                MainProducts(model: product)
                                    .environmentObject(favoriteManager) // استخدم نفس الـ manager اللي فوق
                            }
                            .padding()
                        }
                        
                    }
                    Spacer()
                }}
            .ignoresSafeArea(edges: .top)
        }
        Spacer()
    }
}

        
    
        #Preview {
            Favorit(isPresented1: .constant(true))
                .environmentObject(FavoritManger()) // ✅ عشان يشتغل في الـ Preview
        }
    
