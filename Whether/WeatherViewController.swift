//
//  WeatherViewController.swift
//  Whether
//
//  Created by SyenaDeveloper on 15/05/26.
//

import UIKit

class WeatherViewController: UIViewController {
    
    @IBOutlet weak var cityLabel: UILabel!
    
    @IBOutlet weak var temperatureLabel: UILabel!
    
    @IBOutlet weak var conditionLabel: UILabel!
    
    var cityName = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        fetchWeather()
    }
    
    func fetchWeather() {
        
        let apiKey = "104aab91af0d4de588872251261505"
        
        let urlString =
        "https://api.weatherapi.com/v1/current.json?key=\(apiKey)&q=\(cityName)"
        
        let url = URL(string: urlString)!
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let data = data {
                
                do {
                    
                    let result =
                    try JSONDecoder().decode(WeatherData.self, from: data)
                    
                    DispatchQueue.main.async {
                        
                        self.cityLabel.text =
                        "City: \(result.location.name)"
                        
                        self.temperatureLabel.text =
                        "Temperature: \(result.current.temp_c)°C"
                        
                        self.conditionLabel.text =
                        "Condition: \(result.current.condition.text)"
                    }
                    
                } catch {
                    
                    print(error)
                    
                    print(String(data: data,
                                 encoding: .utf8)!)
                }
            }
            
        }.resume()
    }
}

