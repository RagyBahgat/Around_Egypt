//
//  SearchTextFieldView.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import SwiftUI

struct SearchTextField: View {
    
    @Binding var searchText: String
    var onSearch: (() -> Void)?
    
    var body: some View {
        ZStack {
            HStack(spacing: 4) {
                Image("search")
                    .frame(width: 14, height: 14)
                
                TextField("Try \"Luxor\"", text: $searchText)
                    .font(.system(size: 16))
                    .frame(maxWidth: .infinity)
                    .submitLabel(.search)
                    .onSubmit {
                        onSearch?()
                    }
                    .accessibilityIdentifier("searchTextField")
            }
            .padding(.horizontal, 14)
        }
        .frame(maxWidth: .infinity, maxHeight: 36)
        .background(Color.gray)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    SearchTextField(searchText: .constant(""))
}
