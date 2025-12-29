import SwiftUI

struct Cateogry: View {
    let colomss = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    @StateObject var cartmanger = CartManger()
    
    @EnvironmentObject var favoriteManager: FavoritManger
    @State private var path = NavigationPath()
    var body: some View {
        NavigationStack(path: $path){
            VStack(spacing: 0) {
                // ✅ الهيدر الأخضر
                ZStack {
                    RoundedRectangle(cornerRadius: 0)
                        .foregroundStyle(Color.green)
                        .frame(height: 150)
                    
                    VStack {
                        HStack {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(Color.white)
                            
                            Spacer()
                            
                            Text("Categories")
                                .font(.system(size: 20, design: .default))
                                .foregroundStyle(Color.white)
                                .bold()
                            
                            Spacer()
                        }
                        .padding(.bottom, -64)
                    }
                    .padding()
                }
                .ignoresSafeArea(edges: .top)
                
                // ✅ محتوى الصفحة
                ScrollView(.vertical, showsIndicators: false) {
                    LazyVGrid(columns: colomss, spacing: 16) {
                        ForEach(Catigories) { item in
                            Bt1(im: item.image, txt: item.texxt){
                                path.append(item.type)
                                // ✅ التنقل حسب نوع القسم
                            } .environmentObject(cartmanger)
                               
                                .environmentObject(favoriteManager)
                        }
                    }
                    .navigationDestination(for: CategoryType.self) { type in
                        switch type {
                        case .vitamins:
                           Vaitamis()
                        case .cosmetics:
                           Cosmatics()
                        case .medicines:
                         Medesin(model: products[0])
                                .navigationBarBackButtonHidden()
                            
                        }
                    }
//                               } .environmentObject(cartmanger)
                      
                           }
                    .padding()
                }
            }
        }
    }


#Preview {
    Cateogry()
        .environmentObject(FavoritManger())
        .environmentObject(CartManger())
}
