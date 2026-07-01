//
//  ViewController.swift
//  Chipgate
//
//  Created by Christopher Gonzalez on 10/25/15.
//  Copyright © 2015 Christopher Gonzalez. All rights reserved.
//

import UIKit

@asmname("MGCopyAnswer")
func MGCopyAnswer(_: CFStringRef) -> Optional<Unmanaged<CFPropertyListRef>>;

class ViewController: UIViewController {
    
    @IBOutlet var chipModel: UILabel!
    @IBOutlet var chipManufacturer: UILabel!
    
    lazy var chip: NSString = {
        
        guard let result = MGCopyAnswer( NSString(string: "HardwarePlatform") )?.takeRetainedValue() as? NSString
            
            else {
                
                return "Somthing wrong"
                
        }
        
        return result as String
        
    }()
    
    override func preferredStatusBarStyle() -> UIStatusBarStyle {
        return UIStatusBarStyle.LightContent
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let manufacturer = chip.isEqualToString("s8000") ? "Samsung" : chip.isEqualToString("s8003") ? "TSMC" : "Unknown"
        
        chipManufacturer.text = manufacturer
        chipModel.text = chip as String
        
        // Do any additional setup after loading the view, typically from a nib.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

}