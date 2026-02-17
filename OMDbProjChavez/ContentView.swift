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
    @State var allResults: [[String : Any]] = []
    @State var oR = false
    @State var check = false
    var body: some View {
        VStack {
            
            Text("Search Movie")
            TextField("", text: $name)
                .onChange(of: name) { oldValue, newValue in
                    getMovie()
                }
            Button("Search"){
                getMovie()
                oR = true
                
            }
            
            if !check{
                Text("Release Date")
                Text(date)
            }else{
                
            }
            List{
                Text("Other Results")
                    .font(.title)
                    .foregroundStyle(oR ? .black : .white)
                ForEach(0..<allResults.count, id: \.self){ i in
                    let t = allResults[i]["Title"]!
                    let y = allResults[i]["Year"]!
                    if t as! String != name {
                        HStack{
                            Text("\(t)")
                            Text("---")
                            Text("\(y)")
                        }
                        
                    }
                }
            }
            Button("Why doesn't this work"){
                check = true
            }

        }
        .padding()
        .onAppear(){
            //getMovie()
        }
        .alert("This movie does not exist", isPresented: $check){
            Button("Close", role: .cancel){
            
            }
        }
    }
    func getMovie(){
        
        Task {
            
            //
            print("happened")
            let session = URLSession.shared
            
            let q = name.trimmingCharacters(in: .whitespacesAndNewlines)
                .addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            //creating URL for api call (you need your apikey)
            // The website has https: if you are not at school.  We delete the s because of the app Transport settings
            let movieURL = URL(string: "http://www.omdbapi.com/?apikey=c088fd7e&s=\(q)")!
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
                        if let jsonObj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                           let results = jsonObj["Search"] as? [[String: Any]] {
                            
                            allResults = results
                            
                            let query = name
                                .trimmingCharacters(in: .whitespacesAndNewlines)
                                .lowercased()
                            
                            let filtered = results.filter {
                                ($0["Title"] as? String)?
                                    .lowercased() == query
                            }
                            
                            print("Filtered:", filtered)
                            DispatchQueue.main.async {
                                if let movie = filtered.first {
                                    check = false
                                    let year = movie["Year"] as? String ?? "Unknown"
                                    date = year
                                }else{
                                    check = true
                                }
                            }
                        }else{
                            check = true
                        }
                        
                        /*if let jsonObj = try? JSONSerialization.jsonObject(with: data, options: .allowFragments) as? NSDictionary {
                         // print the jsonObj to see structure
                         print(jsonObj)
                         print("hi")
                         
                         /*if let real = jsonObj.value(forKey: "Released"){
                          DispatchQueue.main.async {
                          // making the value show up on a label
                          date = "\(real)"
                          }
                          
                          }*/
                         
                         
                         
                         
                         }else{
                         print("error")
                         exist = false
                         }*/
                    }else{
                        print("error")
                        exist = false
                    }
                }
            }
            dataTask.resume()
            
        }
    }
    func change(ch: Bool){
        check = true
    }
}

#Preview {
    ContentView()
}
