//
//  Predators.swift
//  JPApexPredators
//
//  Created by 阿福 on 31/12/2025.
//

import Foundation

class Predators {
    var allApexPredators: [ApexPredator] = []
    var apexPredators: [ApexPredator] = []
    
    init() {
        decodeApexPredatorData()
    }
    
    func decodeApexPredatorData() {
        if let url = Bundle.main.url(forResource: "jpapexpredators", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                allApexPredators = try decoder.decode([ApexPredator].self, from: data)
            } catch {
                print("Error decoding JSON data: \(error)")
            }
        }
    }
    
    func search(for searchTerm: String) -> [ApexPredator] {
        if searchTerm.isEmpty {
            return apexPredators
        }
        
        return apexPredators.filter {
            $0.name.localizedCaseInsensitiveContains(searchTerm)
        }
    }
    
    func sort(by alphabetical: Bool) {
        apexPredators.sort {
            if alphabetical {
                return $0.name < $1.name
            }
            
            return $0.id < $1.id
        }
    }
    
    func filter(by type: APType) {
        if type == .all {
            apexPredators = allApexPredators
            return
        }
        apexPredators = allApexPredators.filter { $0.type == type }
    }
}
