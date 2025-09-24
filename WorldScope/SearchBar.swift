//
//  SearchBar.swift
//  Forelesning9
//
//  Created by Nadeem Ahmed on 24/09/2025.
//

import SwiftUI

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        
        HStack{
            Image(systemName: "magnifyingglass")
            
            TextField("Search...", text: $text)
                .textFieldStyle(.roundedBorder)
                .padding()
        }
        
    }
}

#Preview {
    SearchBar(text: .constant(""))
}
