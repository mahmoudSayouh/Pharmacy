//
//  Language.swift
//  Pharmacy
//
//  Created by ماك on 29/08/2025.
//

import SwiftUI

struct Language: View {
    @AppStorage("selectedLanguage") private var selectedLanguage: String = "ar" // نخزن اللغة في AppStorage
    
    @Environment(\.dismiss) var dismiss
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
            Text("Language")
                .font(.system(size: 28, weight: .bold))
                .padding(.trailing, 21.0)
                .foregroundStyle(.white)
            Spacer()
        }
        
        .frame(height: 80)
        .background(.green)
        VStack{
            
            VStack(spacing: 20) {
                // Arabic option
                LanguageRow(language: "Arabic", code: "ar", selectedLanguage: $selectedLanguage)
                
                // English option
                LanguageRow(language: "English", code: "en", selectedLanguage: $selectedLanguage)
            }
            .padding()
            
        }
        Spacer()
    }
    
    
    
    
 
    struct LanguageRow: View {
        let language: String
        let code: String
        @Binding var selectedLanguage: String
        
        var body: some View {
            Button(action: {
                selectedLanguage = code
            }) {
                HStack {
                    Text(language)
                        .foregroundColor(.primary)
                    Spacer()
                    ZStack {
                        Circle()
                            .stroke(Color.green, lineWidth: 2)
                            .frame(width: 24, height: 24)
                        if selectedLanguage == code {
                            Circle()
                                .fill(Color.green)
                                .frame(width: 16, height: 16)
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .shadow(radius: 1)
                
            }
            .buttonStyle(PlainButtonStyle())
        }}}

#Preview {
    Language()
}
