//
//  CountryRowView.swift
//  Forelesning9
//
//  Created by Nadeem Ahmed on 23/09/2025.
//

import SwiftUI

struct CountryRowView: View {
    let country: Country
    @State private var showingDetail = false  // Kontrollerer om popup skal vises
    
    var body: some View {
        HStack {
            // Laster og viser flagget
            AsyncImage(url: URL(string: country.flags?.png ?? "")) { image in
                image.resizable()
            } placeholder: {
                ProgressView() // Spinner mens bildet laster
            }
            .frame(width: 50, height: 30)
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.gray.opacity(0.3)))
            
            // Landets navn og befolkning
            VStack(alignment: .leading) {
                Text(country.name.common)
                    .font(.headline)
                if let population = country.population {
                    Text("Population: \(population)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer() // Skyver innhold til venstre
        }
        .contentShape(Rectangle()) // Gjør hele raden klikkbar
        .onTapGesture {
            showingDetail = true // Åpner popup når bruker trykker
        }
        .sheet(isPresented: $showingDetail) {
            CountryDetailView(country: country) // Viser detaljert view som popup
        }
    }
}
