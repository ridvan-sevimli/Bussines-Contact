//
//  DetailView.swift
//  BussinesContact
//
//  Created by ridvan sevimli on 19.06.23.
//

import SwiftUI


struct DetailView : View{
    var entry : Contacts
    var body : some View{
        VStack{
            if(entry.online){
                Image(systemName:"circlebadge.fill" )
                    .foregroundColor(.green)
            }else{
                Image(systemName:"circlebadge.fill" )
                    .foregroundColor(.red)
            }
            HStack{
                AsyncImage(url: URL(string: entry.contactPhoto ?? "")) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 250, height: 250)
                .clipShape(Circle())
                .padding(.trailing, 10)
            }

            Text(entry.companyName).font(.headline)
            Text(entry.address)
            Text(entry.getNumber)
        }
    }
}


