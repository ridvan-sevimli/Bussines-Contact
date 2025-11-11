//
//  ViewModel.swift
//  BussinesContact
//
//  Created by ridvan sevimli on 19.06.23.
//

import SwiftUI


class ViewModel: ObservableObject{
    @Published var data = [Contacts]()

    func download() async throws -> Data {
        let url =  URL(string: "https://dublin.zhaw.ch/~stme/moba/contacts.json")
        let jsonData = try Data(contentsOf: url!)
        return jsonData
    }
    
    // use the previous method to dowload json
    //from a server
    func loadDataAsync() async{
        do{
            let data = try await download()
            let decoder = JSONDecoder()
            let d = try decoder.decode([Contacts].self, from: data)
            
            await MainActor.run{
                self.data = d
            }
        }catch{
            fatalError("Couldn't load file from server")
        }
    }
    
    
    func loadData(){
        Task{
            await loadDataAsyncJsonFile()
        }
    }
    
    // use the previous method to dowload json
    //from a server
    func loadDataAsyncJsonFile() async{
        do{
            //read the file. Note that you can also use a url alter
            let file = Bundle.main.url(forResource: "Contact", withExtension: "json")
            //create a data intance
            let jsonData = try Data(contentsOf: file!)
            let decoder = JSONDecoder()
            //and decode it to Person
            let d = try decoder.decode([Contacts].self, from: jsonData)
           
            await MainActor.run{
                self.data = d
            }
        }catch{
            fatalError("Couldn't load file from main bundle:\n\(error)")
        }
    }

}
