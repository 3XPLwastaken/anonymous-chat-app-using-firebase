//
//  FontCatalog.swift
//  jhioiouhgui
//
//  Created by DANIEL ARGHAVANI BADRABAD on 2/5/26.
//


import UIKit

struct FontCatalog {
    static let allFonts: [String] = {
        UIFont.familyNames
            .sorted()
            .flatMap { family in
                UIFont.fontNames(forFamilyName: family).sorted()
            }
    }()
}
