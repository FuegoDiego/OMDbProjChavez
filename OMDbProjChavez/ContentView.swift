//
//  ContentView.swift
//  OMDbProjChavez
//
//  Created by DIEGO CHAVEZ on 2/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .onAppear(){
            getMovie()
        }
    }
    func getMovie(){
        //
        let session = URLSession.shared
        
        //creating URL for api call (you need your apikey)
        // The website has https: if you are not at school.  We delete the s because of the app Transport settings
        let movieURL = URL(string: "http://www.omdbapi.com/?i=tt3896198&apikey=c088fd7e")!
        let dataTask = session.dataTask(with: movieURL) {
            // completion handler: happens on a different thread, could take time to get data
            (data: Data?, response: URLResponse?, error: Error?) in
            if let error = error {
                print("Error:\n\(error)")
            } else {
                // if there is data
                if let data = data {
                    // convert data to json Object
                    if let jsonObj = try? JSONSerialization.jsonObject(with: data, options: .allowFragments) as? NSDictionary {
                        // print the jsonObj to see structure
                        print(jsonObj)
                        print("hi")
                        
                        
                        
                    }else{
                        print("error")
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
