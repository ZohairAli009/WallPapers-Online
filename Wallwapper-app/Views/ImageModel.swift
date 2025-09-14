//
//  ImageModel.swift
//  Wallwapper-app
//
//  Created by Zohair on 02/08/2024.
//

import UIKit

struct ImageData: Codable{
    var hits: [Hit]
}


struct Hit: Codable{
    
    var userImageURL: String
    var imageWidth: Float
    var imageHeight: Float
}
