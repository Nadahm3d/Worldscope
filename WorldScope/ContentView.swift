//
//  ContentView.swift
//  Forelesning9
//
//  Created by Nadeem Ahmed on 23/09/2025.
//
import SwiftUI

struct ContentView: View {
    
    @State private var isLoading = false
    @State private var countries: [Country] = []
    @State private var errorMessage: String?
    @State private var selectedRegion = "europe"
    @State private var searchText = ""
    
    
    // Filtrer land etter søketekst (eller vis alle hvis tomt)
    var filteredCountries: [Country] {
        if searchText.isEmpty {
            return countries
        } else {
            return countries.filter { country in
                country.name.common.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    // Regioner tilgjengelig i API
    let regions = ["africa", "americas", "asia", "europe", "oceania"]
    
    var body: some View {
        NavigationView {
            VStack {
                // Overskrift
                Text("Countries of the world")
                    .font(.title)
                
                // Søkefelt
                SearchBar(text: $searchText)
                
                // Velg region med segmentert picker
                Picker("Pick Region", selection: $selectedRegion) {
                    ForEach(regions, id: \.self) { region in
                        Text(region.capitalized)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                .onChange(of: selectedRegion) {
                    // Last inn land når region endres
                    Task { await getCountries() }
                }
                
                // Viser innhold basert på state
                if isLoading {
                    ProgressView("Getting Countries...") // loader
                } else if let errorMessage = errorMessage {
                    Text(errorMessage).foregroundColor(.red) // feilmelding
                } else {
                    // Viser filtrerte land i liste
                    List(filteredCountries) { country in
                        CountryRowView(country: country)
                    }
                }
            }
            .navigationTitle("Countries in \(selectedRegion.capitalized)")
            // Hent land ved oppstart
            .task { await getCountries() }
        }
    }
    
    // Hent og sorter land fra API
    func getCountries() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let url = URL(string: "https://restcountries.com/v3.1/region/\(selectedRegion)")!
            let (data, _) = try await URLSession.shared.data(from: url)
            
            // Dekod JSON til Country-modeller
            let fetchedCountries = try JSONDecoder().decode([Country].self, from: data)
            
            // Sorter alfabetisk etter navn
            countries = fetchedCountries.sorted { $0.name.common < $1.name.common }
            isLoading = false
        } catch {
            errorMessage = "Whoops! something happened: \(error.localizedDescription)"
            isLoading = false
        }
    }
}

#Preview {
    ContentView()
}
