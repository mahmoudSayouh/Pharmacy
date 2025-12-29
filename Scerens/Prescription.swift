//
//  Prescription.swift
//  Pharmacy
//
//  Created by ماك on 15/08/2025.
//

import SwiftUI

struct Prescription: View {
    
    @Environment(\.dismiss) var dismiss
    @State private var text: String = ""

    var body: some View {
        VStack(spacing: 20) {
            
            // ===== Header =====
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left") // chevron أحسن شكلاً
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.leading, 12) // padding داخلي
                        .padding(.vertical, 8)
                }
                
                Spacer()
                
                Text("Prescription")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Spacer()
                
                // علشان النص يكون في النص بالظبط
                Spacer()
                    .frame(width: 40)
            }
            .frame(maxWidth: .infinity, maxHeight: 90, alignment: .center)
            .background(.green)
            
            // ===== Body =====
            VStack(alignment: .leading, spacing: 20) {
                
                Text("Snap a picture of your medical prescription and upload it, and our expert team will accurately read it and provide you with clear information. Don’t worry about unclear handwriting or handwritten text—we’re here to help!")
                    .font(.headline)
                    .foregroundStyle(.gray)
                    .lineSpacing(6)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Image("190")
                    .resizable()
                    .padding(.leading, 73.0)
                    .scaledToFit()
                    .frame(maxWidth: 300)
                    .cornerRadius(10)
                    .shadow(radius: 4)
                   
                
                // ===== Description Title =====
                HStack {
                    Text("Description")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundStyle(.black)
                    
                    Spacer()
                }
                .padding(.horizontal)
                
                // ===== TextField =====
                TextField("XXXXXXX", text: $text)
                    .padding()
                    .frame(width: 350, height: 120)
                    .background(Color.blue.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.green.opacity(0.6), lineWidth: 1.2) // أنعم من border
                    )
                    .cornerRadius(12)
                    .shadow(color: .green.opacity(0.15), radius: 4, x: 0, y: 2)
                    .padding(.horizontal)
                
                // ===== Button =====
                Button {
                    
                } label: {
                    Text("Add Prescription")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.green)
                        )
                        .padding(.horizontal, 40)
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    Prescription()
}
