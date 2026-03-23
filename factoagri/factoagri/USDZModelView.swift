//
//  USDZModelView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 24/05/25.
//

import SwiftUI
import RealityKit
import UIKit

struct USDZModelView: UIViewRepresentable {
    let modelName: String

    class Coordinator: NSObject {
        var modelEntity: ModelEntity?
        var autoSpinTimer: Timer?

        // Start auto-spinning (looped rotation)
        func startAutoSpin() {
            stopAutoSpin()
            autoSpinTimer = Timer.scheduledTimer(withTimeInterval: 0.02, repeats: true) { [weak self] _ in
                guard let self = self, let model = self.modelEntity else { return }
                let anglePerFrame: Float = .pi / 180
                let incrementalRotation = simd_quatf(angle: anglePerFrame, axis: [0, 1, 0])
                model.setOrientation(incrementalRotation * model.orientation, relativeTo: nil)
            }
        }

        func stopAutoSpin() {
            autoSpinTimer?.invalidate()
            autoSpinTimer = nil
        }

        // Handle long press start/stop
        @objc func handleLongPress(_ gesture: UILongPressGestureRecognizer) {
            switch gesture.state {
            case .began:
                stopAutoSpin()
            case .ended, .cancelled:
                startAutoSpin()
            default:
                break
            }
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> ARView {
        #if targetEnvironment(simulator)
        let view = ARView(frame: .zero)
        let label = UILabel()
        label.text = "3D model preview only on a real device"
        label.textAlignment = .center
        label.textColor = .blue
        label.numberOfLines = 0
        label.frame = view.bounds
        view.addSubview(label)
        return view
        #else
        let arView = ARView(frame: .zero)
        arView.automaticallyConfigureSession = false
        arView.renderOptions.insert(.disableCameraGrain)
        arView.renderOptions.insert(.disableDepthOfField)
        arView.renderOptions.insert(.disableMotionBlur)

        let filename = modelName.lowercased()
        if let url = Bundle.main.url(forResource: filename, withExtension: "usdz") {
            do {
                let modelEntity = try ModelEntity.loadModel(contentsOf: url)
                modelEntity.setScale(SIMD3<Float>(0.01, 0.01, 0.01), relativeTo: nil)
                modelEntity.generateCollisionShapes(recursive: true)

                let anchor = AnchorEntity(world: [0, 0, 0])
                anchor.addChild(modelEntity)

                let light = DirectionalLight()
                light.light.intensity = 20000
                light.look(at: .zero, from: [1, 1, 1], relativeTo: nil)
                anchor.addChild(light)

                arView.scene.anchors.append(anchor)
                arView.installGestures([.scale, .translation], for: modelEntity)

                context.coordinator.modelEntity = modelEntity
                context.coordinator.startAutoSpin()

                let longPressGesture = UILongPressGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.handleLongPress(_:)))
                longPressGesture.minimumPressDuration = 0.1 // Very responsive
                arView.addGestureRecognizer(longPressGesture)

            } catch {
                print("Failed to load model: \(error)")
            }
        }

        return arView
        #endif
    }

    func updateUIView(_ uiView: ARView, context: Context) {}
}
