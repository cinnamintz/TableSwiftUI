//
//  ContentView.swift
//  TableSwuitUI
//
//  Created by Sherrillo, Ashley on 3/25/26.
//

import SwiftUI
let data = [
    Item(name: "Pepe's Tacos", neighborhood: "Downtown", desc: "This food truck offers delicious birria tacos served with a warm consomme.", lat: 30.273320, long: -97.753550, imageName: "rest1"),
    Item(name: "Biscuits + Groovy", neighborhood: "Hyde Park", desc: "Groovy little neighborhood truck serving up biscuits in a variety of styles.", lat: 30.313960, long: -97.719760, imageName: "rest2"),
    Item(name: "Veracruz All Natural", neighborhood: "Mueller", desc: "This is one of many locations for the beloved taco mavens of Austin.", lat: 30.2962244, long: -97.7079799, imageName: "rest3"),
    Item(name: "Vaquero Taquero", neighborhood: "UT", desc: "Delicious tacos with a convenient walk up window. ", lat: 30.295190, long: -97.736540, imageName: "rest4"),
    Item(name: "Uncle Nicky's", neighborhood: "Hyde Park", desc: "Serving up Italian specialties and drinks.", lat: 30.304890, long: -97.726220, imageName: "rest5")
]
    struct Item: Identifiable {
        let id = UUID()
        let name: String
        let neighborhood: String
        let desc: String
        let lat: Double
        let long: Double
        let imageName: String
    }




struct ContentView: View {
    
    var body: some View {
        NavigationView {
        VStack {
                   List(data, id: \.name) { item in
                       // enclose the entire HStack in the NavigationLink to create the link to the Detail View and send the data
                                           NavigationLink(destination: DetailView(item: item)) {
                                               HStack {
                           Image(item.imageName)
                               .resizable()
                               .frame(width: 50, height: 50)
                               .cornerRadius(10)
                       VStack(alignment: .leading) {
                               Text(item.name)
                                   .font(.headline)
                               Text(item.neighborhood)
                                   .font(.subheadline)
                           } // end internal VStack
                       } // end HStack
                   } //end NavigationView
                   } // end List
               } // end VStack
        .listStyle(PlainListStyle())
                .navigationTitle("Austin Restaurants")
            } // end NavigationView
    }//end body
}//end ContentView
struct DetailView: View {
       let item: Item
               
       var body: some View {
           VStack {
               Image(item.imageName)
                   .resizable()
                   .aspectRatio(contentMode: .fit)
                   .frame(maxWidth: 200)
               Text("Neighborhood: \(item.neighborhood)")
                   .font(.subheadline)
               Text("Description: \(item.desc)")
                   .font(.subheadline)
                   .padding(10)
                   } // end VStack
                    .navigationTitle(item.name)
                    Spacer()
        } // end body
     } // end DetailView

#Preview {
    ContentView()
}
