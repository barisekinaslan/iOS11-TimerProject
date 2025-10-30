//
//  ViewController.swift
//  TimerProject
//
//  Created by Barış Ekin Aslan on 13.05.2024.
//

import UIKit

class ViewController: UIViewController {
    
    var timer = Timer()
    var counter = 0

    @IBOutlet weak var timeLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        counter = 10
        timeLabel.text = "Time: \(counter)"
        
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(timerFunction), userInfo: nil, repeats: true)

    }
    
    @objc func timerFunction() {
        
        timeLabel.text = "Time: \(counter)"
        counter -= 1
        if counter == 0 {
            timer.invalidate()
            timeLabel.text = "Time is over."
        }
        
    }

    @IBAction func buttonClicked(_ sender: Any) {
        print("button clicked")
    }
    
}

