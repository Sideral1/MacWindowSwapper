import AppKit
import CoreGraphics


// Creating custom errors
enum AppErrors: Error
{
    case screenNumberError
    case noFocusedWindow
}


// 1. ============================= Finding all screens

// Retrieving all screens
let screensAvailable = NSScreen.screens

// Ensuring only two screens are found
if screensAvailable.count != 2 {
    throw AppErrors.screenNumberError
}

// Printing screen options
for screen in screensAvailable {
    print(screen.localizedName)
    print(screen.frame)
}

// Getting mac dimensions
let macDimensions = screensAvailable[0].localizedName == "Built-in Retina Display" ? 
    screensAvailable[0].frame :
    screensAvailable[1].frame

// Check whether a window is inside the mac screen
func isWindowInsideMacScreen(_ bounds: [String: Int]) -> Bool {
    
    // Calculate total area
    // let windowArea = 
    print("HERE: \(bounds)")
    // Calculate how much of the total area is inside mac screen
    // If greater than 50% belongs to mac, else belongs to second screen

    return false
}

// 2. ============================= Finding all visible windows

// Creating window retrieval options
let options: CGWindowListOption = [
    CGWindowListOption.optionOnScreenOnly
]

// Getting window list
let windowList = CGWindowListCopyWindowInfo(
    options,
    kCGNullWindowID
)

// Creating arrays to store windows that belong to screens
var macScreen: [[String: Any]] = []
var secondaryScreen: [[String: Any]] = []

// Executing only if windows exist and casting them
if let windows = windowList as? [[String: Any]] {

    // Iterating through windows
    for window in windows {

        // Getting optional values
        let layerOptional = window[kCGWindowLayer as String] as? Int
        let boundsOptional = window[kCGWindowBounds as String] as? [String: Int]

        // If layer and bounds exist and layer is equal to 0
        if 
        let layer = layerOptional, layer == 0, 
        let bounds = boundsOptional  {

            // If window in mac screen
            if isWindowInsideMacScreen(bounds) {
                macScreen.append(window)
            }
            else {
                secondaryScreen.append(window)
            }
        }   
    }
}


func printWindows(_ windows: [[String: Any]]) {
    for window in windows {
        let owner = window[kCGWindowOwnerName as String] as? String
        let name = window[kCGWindowName as String] as? String
        let bounds = window[kCGWindowBounds as String]
        let windowID = window[kCGWindowNumber as String] as? Int

        print("Application:", owner ?? "Unknown")
        print("Window name:", name ?? "Unknown")
        print("Window ID:", windowID ?? -1)
        print("Bounds:", bounds ?? "Unknown")
        print("----------------")
    }
}

print("\n\n")
print("======== MAC SCREEN ========")
printWindows(macScreen)
print("\n\n")
print("======== SECONDARY SCREEN ========")
printWindows(secondaryScreen)

