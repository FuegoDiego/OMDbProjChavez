//
//  ContentView.swift
//  OMDbProjChavez
//
//  Created by DIEGO CHAVEZ on 2/12/26.
//

import SwiftUI

struct ContentView: View {
    @State var name = ""
    @State var date = ""
    @State var exist = true
    var body: some View {
        VStack {
            
            Text("Movie Name: \(name)")
            Text("Release date: \(date)")
            
            Text("Search Movie")
            TextField("", text: $name)
            Button("Search"){
                getMovie()
            }
            if exist{
                Text("Release Date")
            }else if name == ""{
                
            }else{
                Text("Doesn't Exist")
            }

        }
        .padding()
        .onAppear(){
            getMovie()
        }
    }
    func getMovie(){
        //
        print("happened")
        let session = URLSession.shared
        
        //creating URL for api call (you need your apikey)
        // The website has https: if you are not at school.  We delete the s because of the app Transport settings
        let movieURL = URL(string: "http://www.omdbapi.com/?apikey=c088fd7e&s=\(name)")!
        print("stuff")
        let dataTask = session.dataTask(with: movieURL) { (data: Data?, response: URLResponse?, error: Error?) in
            if let error = error {
                print("Error:\n\(error)")
                exist = false
            } else {
                // if there is data
                print("hi")
                if let data = data {
                    // convert data to json Object
                    if let jsonObj = try? JSONSerialization.jsonObject(with: data, options: .allowFragments) as? NSDictionary {
                        // print the jsonObj to see structure
                        print(jsonObj)
                        print("hi")
                        
                            if let real = jsonObj.value(forKey: "Released"){
                                DispatchQueue.main.async {
                                                                        // making the value show up on a label
                                        date = "\(real)"
                                                                    }

                            }
                            
                        
                        
                        
                    }else{
                        print("error")
                        exist = false
                    }
                }else{
                    print("error")
                    exist = false
                }
            }
        }
        dataTask.resume()
    }
}

#Preview {
    ContentView()
}
