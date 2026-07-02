//
//  ViewController.swift
//  Whether
//
//  Created by SyenaDeveloper on 15/05/26.
//
import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var cityTextField: UITextField!

    override func prepare(for segue: UIStoryboardSegue,
                          sender: Any?) {

        let destination =
        segue.destination as! WeatherViewController

        destination.cityName =
        cityTextField.text ?? ""
    }
}
