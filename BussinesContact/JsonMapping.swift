//
//  JsonMapping.swift
//  BussinesContact
//
//  Created by ridvan sevimli on 19.06.23.
//

import SwiftUI


struct Contacts: Decodable, Identifiable{
    var companyName : String
    var contact : String
    var address: String
    var phones: [Phone]
    var contactPhoto: String?
    var online: Bool
    var id : String {
        get{
            return UUID().uuidString
        }
    }
    
    var getNumber : String {
        let type = phones[0]
        return "\(type)"
    }
    
    private enum CodingKeys: String, CodingKey {
        case companyName, contact, address, phones
        case contactPhoto = "contact_photo"
        case online
    }
    

}

struct Phone : Decodable {
    var type: String
    var number: String
}


