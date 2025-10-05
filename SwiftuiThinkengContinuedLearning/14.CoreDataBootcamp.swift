//
//  14.CoreDataBootcamp.swift
//  SwiftuiThinkengContinuedLearning
//
//  Created by Алан Парастаев on 21.09.2025.
//

import SwiftUI
import CoreData

class CoreDataViewModel: ObservableObject {
    
    let container: NSPersistentContainer
    @Published var savedEntities: [MoviesEntity] = []
    
    init() {
        container = NSPersistentContainer(name: "MoviesContainer")
        container.loadPersistentStores { description, error in
            if let error = error {
                print ("ERROR LOADING CORE DATA: \(error)")
            }
               
        }
        fetchMovies()
    }
    
    
    func fetchMovies() {
        let request = NSFetchRequest<MoviesEntity >(entityName: "MoviesEntity")
        
        do {
            savedEntities = try container.viewContext.fetch(request)
        } catch let error {
            print ("ERROR FETCHING MOVIES: \(error)")
        }
    }
    
    func addMovies(text: String) {
        let newMovie = MoviesEntity(context: container.viewContext)
        newMovie.name = text
        saveData()
    }
    
    func updateMovies(entity: MoviesEntity) {
        let currentName = entity.name ?? ""
        let newName = "\(currentName) updated"
        entity.name = newName
        saveData()
    }
    
    func deleteMovies(indexSet: IndexSet) {
        guard let index = indexSet.first else { return }
        let entity = savedEntities[index]
        container.viewContext.delete(entity)
        saveData()
        
    }
    
    func saveData() {
        do {
            try container.viewContext.save()
            fetchMovies()
        } catch let error {
            print ("ERROR SAVING DATA: \(error)")
        }
    }
}

struct CoreDataBootcamp: View {
    
    // MARK: Доступ ко всем фенкциям попучаем c помощью @StateObject через переменную vm
    
    @StateObject var vm = CoreDataViewModel()
    @State var textFieldText: String = ""
    
    
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                TextField("Enter Movie Name", text: $textFieldText)
                    .font(.headline)
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    
                
                Button(action: {
                    vm.addMovies(text: textFieldText)
                    textFieldText = ""
                }) {
                    Text("Add Movie")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(Color(#colorLiteral(red: 0.1474181116, green: 0.664472878, blue: 0.5341714621, alpha: 1)))
                        .cornerRadius(10)
                        
                }
                .padding(.horizontal)
                
                List {
                    ForEach(vm.savedEntities) { entity in
                        Text(entity.name ?? "no name")
                            .onTapGesture {
                                vm.updateMovies(entity: entity)
                            }
                    }
                    .onDelete(perform: vm.deleteMovies)
                }
                
            }
            .navigationTitle("Movies")
            
        }
        
    }
}

#Preview {
    CoreDataBootcamp()
}
