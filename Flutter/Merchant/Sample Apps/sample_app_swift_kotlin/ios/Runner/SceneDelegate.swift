//
//  SceneDelegate.swift
//  Runner
//
//  Created by Vishnu on 28/12/26.
//

import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {

    override func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        super.scene(scene, willConnectTo: session, options: connectionOptions)

        guard let controller = window?.rootViewController as? FlutterViewController else {
            return
        }

        // Use the exact call from your current AppDelegate.swift
        Minkasu2FAUtils.shared.setUpMinkasu2FAWithEngine(engine: controller.engine)
    }
}
