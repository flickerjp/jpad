import Foundation
import TinyToneCore

extension TinyTonePatch {
    /// Default factory program (`TinyTone.json` in TinyToneCore).
    static let jpadFactory: TinyTonePatch = {
        guard let patch = TinyToneFactoryPresets.patch(named: "PianoConcert") else {
            fatalError("Factory preset PianoConcert.json is missing from TinyToneCore.")
        }
        return patch
    }()

    static let defaultPatch = jpadFactory
}
