//
//  DramaDetailViewController.swift
//  Flixy
//
//  Created by Ronte' Parker on 2/7/22.
//

import UIKit

class DramaDetailViewController: UIViewController {
    
    var drama: [String:Any]!
    @IBOutlet weak var backdrop: UIImageView!
    @IBOutlet weak var poster: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var synopsisLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        titleLabel.text = drama["title"] as? String
        titleLabel.sizeToFit()
        synopsisLabel.text = drama["overview"] as? String
        
        let baseURL = "https://image.tmdb.org/t/p/w185"
        let posterPath = drama["poster_path"] as? String
        let posterURL = URL(string: baseURL + posterPath!)
        let backdropPath = drama["backdrop_path"] as? String
        let backdropURL = URL(string: "https://image.tmdb.org/t/p/w780" + backdropPath!)
        
        poster.af.setImage(withURL: posterURL!)
        backdrop.af.setImage(withURL: backdropURL!)
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
