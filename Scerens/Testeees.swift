//  Testeees.swift
//  Pharmacy
//
//  Created by ماك on 11/06/2025.
//

import SwiftUI

struct Testeees: View {
    @FocusState private var isFocused: Bool
    @FocusState private var isFocusedee: Bool
    
    @State private var iSANIMATED: Bool = false
    @State  var cx: String = "600"
    @State  var xxxx: String = ""
    @State private var corit: Int? = nil
    
    @State private var count:String = "Hello world"
    
    var body: some View {
        VStack{
            ScrollView{
                // مثال قوي علي Onapper و submit و onsubit و @fucse Stete و fouced Proberty #################
                TextField("Placeholder ", text: $xxxx)
                    .padding()
                    .clipShape(.capsule)
                    .foregroundStyle(.gray)
                    .keyboardType(.default)
                    .focused($isFocused)
                    .submitLabel(.return)
                    .onSubmit {
                        isFocusedee = true
                    }
                    .onAppear {
                        isFocused = true
                    }
                
                TextField("Pasword ", text: $xxxx)
                    .padding()
                    .clipShape(.capsule)
                    .foregroundStyle(.gray)
                    .keyboardType(.default)
                    .focused($isFocusedee)
                    .submitLabel(.return)
                
                // مثال علي extrac
                //        VStack(spacing: 20) {
                //                   Text("Enter Quantity")
                //                       .font(.headline)
                //                       .foregroundColor(.gray)
                //
                //                   TextField("مثال: 5 علب", text: $count)
                //            // نوع الكي بورد
                //                       .keyboardType(.numberPad)
                //                       .textFieldStyle(textss())
                //               }
                //               .padding()
                // مثال on apper
                //        Text(count)
                //            .onAppear {
                //                DispatchQueue.main.asyncAfter(deadline: .now()+3) {
                //                   count = "sobhan alllah "
                //
                Image(cx)
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.black)
                    .frame(width: 200, height: 200)
                    .cornerRadius(20)
                    .offset(x: iSANIMATED ? -100 : 100, y: 0)
                    .animation(.easeInOut(duration: 2).repeatForever(), value: iSANIMATED)
                    .onAppear{
                        iSANIMATED.toggle()
                        StartImageChange()
                    }
                VStack {
                    Button {
                        corit = 2
                    } label: {
                        Text("Go to Card 2")
                            .font(.title)
                    }

                    ScrollView(.horizontal,showsIndicators: false) {
                        
                        HStack(spacing: 20) {
                            ForEach(/*@START_MENU_TOKEN@*/0 ..< 5/*@END_MENU_TOKEN@*/) { zep in
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color.blue)
                                    .strokeBorder(Color.black, lineWidth: 2)
                                    .frame(width: 300, height: 300)
                                    .overlay(content: { Text("\(zep)") })
                                
                                    .scrollTransition(.animated,
                                                      axis: .horizontal,
                                                      transition:  {
                                        view ,
                                        phase in view .opacity(phase.isIdentity ? 1 : 0.5)
                                            .scaleEffect(phase.isIdentity ? 1 : 0.5 )
                                            .rotationEffect(.radians(phase.value))
                                          
                                    }
                                    )  .id(zep)
                            }
                            
                            // لو انا مش عايز منظر عشوائي عنصر ١ بس
                            //                    .containerRelativeFrame(.horizontal, alignment: .center)
                     
                                
                            
                        }
                    }
                    .scrollPosition(id: $corit, anchor: .center)
                }//scrll
               
                    
            }// SCrolllview
        }// VStack
        
      // الهة الوقت الي هتقوله لمي يغيري الصور بعد كام ثانيه
    }
    func StartImageChange() {
        Timer.scheduledTimer(withTimeInterval: 2.2, repeats: true) { _ in
            cx = (cx == "600" ) ? "700" : "600"
        }
        
    }
}
  


struct textss: TextFieldStyle{
    
    func _body(configuration: TextField<Self._Label>) -> some View{
        configuration

            .padding(.horizontal, 16)
                     .padding(.vertical, 12)
                     .background(
                         RoundedRectangle(cornerRadius: 12)
                             .fill(Color(.systemGray6))
                             .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
                     )
                     .font(.system(size: 16))
    }
               
    
}


#Preview {
    Testeees()
}
