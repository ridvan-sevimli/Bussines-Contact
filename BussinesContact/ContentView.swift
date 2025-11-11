//
//  ContentView.swift
//  BussinesContact
//
//  Created by ridvan sevimli on 19.06.23.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var model = ViewModel()
    var body: some View{
        NavigationView{
            List(model.data){ entry in
                NavigationLink(destination: DetailView(entry: entry)){
                    HStack{
                        VStack(alignment: .leading){
                            Text(entry.contact).font(.headline)
                            Text(entry.companyName).font(.subheadline)
                            
                        }
                    }
                }
            }.task{
                model.loadData() // Jason File load
            }.refreshable {
                model.loadData() // Jason File load
            }.navigationTitle("Contacts")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
