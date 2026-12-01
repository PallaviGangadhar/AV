//
//  ViewController.swift
//  AV
//
//  Created by Pallavi Gangadhar on 03/02/26.
//

import UIKit
import AVFAudio
import AVFoundation
import AVKit
class ViewController: UIViewController {
    
    var player : AVAudioPlayer!
    var player1 : AVPlayer!
   
    
    @IBAction func play(_ sender: UIButton) {
        let url = Bundle.main.url (forResource: "audiomp3", withExtension: "mp3")
        player = try!
        AVAudioPlayer(contentsOf: url!)
        player.play()
    }
    
    
    
    @IBAction func pause(_ sender: UIButton) {
        if player.isPlaying{
            player.pause()
        }
        else{
            player.play()
        }
        
    }
    
    
    
    @IBAction func stop(_ sender: UIButton) {
       
        player.stop()
        player.currentTime = 0
    }
    
    
    
    @IBAction func PlayVideo(_ sender: UIButton) {
        let url = Bundle.main.url(forResource: "video", withExtension : "mp4")
              player1 = AVPlayer(url: url!)
              let playerVC = AVPlayerViewController()
              playerVC.player = player1
              present(playerVC, animated: true, completion: nil)
          }
        
         
    @IBAction func Pause(_ sender: UIButton) {
        player1.pause()

    }
    
    
    
    @IBAction func stopvideo(_ sender: UIButton) {
        player1.pause()
        player1.seek(to: .zero)

    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

