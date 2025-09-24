//
//  CountryDetailView.swift
//  Forelesning9
//
//  Created by Nadeem Ahmed on 24/09/2025.
//

import SwiftUI

struct CountryDetailView: View {
    let country: Country
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Header med flagg og navn
            VStack {
                AsyncImage(url: URL(string: country.flags?.png ?? "")) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                } placeholder: {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                }
                .frame(height: 100)
                .cornerRadius(10)
                
                Text(country.name.common)
                    .font(.largeTitle)
                    .bold()
                
                Text(country.name.official)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            
            // Informasjon
            VStack(alignment: .leading, spacing: 10) {
                if let region = country.region {
                    HStack {
                        Text("Region:")
                            .bold()
                        Spacer()
                        Text(region)
                    }
                }
                
                if let subregion = country.subregion {
                    HStack {
                        Text("Subregion:")
                            .bold()
                        Spacer()
                        Text(subregion)
                    }
                }
                
                if let population = country.population {
                    HStack {
                        Text("Population:")
                            .bold()
                        Spacer()
                        Text("\(population)")
                    }
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal)
            
            Spacer()
            
            // Lukk knapp
            Button("Close") {
                dismiss()
            }
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .cornerRadius(10)
            .padding(.horizontal)
        }
        .padding()
    }
    
}

