import AppKit


// Run from the project root: swift scripts/render-icon.swift
// Draw the sticker at each target resolution, simplifying the smallest sizes.
let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let resources = root.appendingPathComponent("resources")
let iconset = root.appendingPathComponent("build/ciip.iconset")
try FileManager.default.createDirectory(at: resources, withIntermediateDirectories: true)
try FileManager.default.createDirectory(at: iconset, withIntermediateDirectories: true)

func color(_ hex: UInt32, _ alpha: CGFloat = 1) -> CGColor {
    CGColor(srgbRed: CGFloat((hex >> 16) & 255) / 255, green: CGFloat((hex >> 8) & 255) / 255,
            blue: CGFloat(hex & 255) / 255, alpha: alpha)
}
func gradient(_ colors: [CGColor], locations: [CGFloat]? = nil) -> CGGradient {
    CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB), colors: colors as CFArray, locations: locations)!
}
func drawIcon(size: Int) throws -> Data {
    let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: size, pixelsHigh: size, bitsPerSample: 8,
                                 samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB,
                                 bytesPerRow: 0, bitsPerPixel: 0)!
    let context = NSGraphicsContext(bitmapImageRep: bitmap)!.cgContext
    context.scaleBy(x: CGFloat(size)/1024, y: CGFloat(size)/1024)
    let tile = CGPath(roundedRect: CGRect(x: 90, y: 90, width: 844, height: 844), cornerWidth: 188, cornerHeight: 188, transform: nil)
    context.saveGState()
    context.setShadow(offset: CGSize(width: 0, height: -13), blur: 24, color: color(0x172820, 0.18))
    context.setFillColor(color(0xE65324)); context.addPath(tile); context.fillPath()
    context.restoreGState()
    func paint(_ path: CGPath, _ colors: [UInt32], from start: CGPoint, to end: CGPoint) {
        context.saveGState()
        context.addPath(path); context.clip()
        context.drawLinearGradient(gradient(colors.map { color($0) }), start: start, end: end,
                                   options: [.drawsBeforeStartLocation, .drawsAfterEndLocation])
        context.restoreGState()
    }
    paint(tile, [0xFFB953, 0xFF702F, 0xE7441C], from: CGPoint(x:340,y:934), to: CGPoint(x:640,y:90))
    context.saveGState()
    context.addPath(tile); context.clip()
    context.setStrokeColor(color(0xFFFFFF,0.55)); context.setLineWidth(6)
    context.addPath(tile); context.strokePath()
    context.translateBy(x:512,y:512)
    context.rotate(by:0.16)
    // A peeled lower corner exposes the warm underside of the paper.
    let sheet = CGMutablePath()
    sheet.move(to: CGPoint(x:-190,y:-240))
    sheet.addLine(to: CGPoint(x:114,y:-240))
    sheet.addCurve(to: CGPoint(x:309,y:-49), control1: CGPoint(x:207,y:-240), control2: CGPoint(x:309,y:-133))
    sheet.addLine(to: CGPoint(x:309,y:121))
    sheet.addQuadCurve(to: CGPoint(x:190,y:240), control: CGPoint(x:309,y:240))
    sheet.addLine(to: CGPoint(x:-190,y:240))
    sheet.addQuadCurve(to: CGPoint(x:-309,y:121), control: CGPoint(x:-309,y:240))
    sheet.addLine(to: CGPoint(x:-309,y:-121))
    sheet.addQuadCurve(to: CGPoint(x:-190,y:-240), control: CGPoint(x:-309,y:-240))
    sheet.closeSubpath()
    context.saveGState()
    context.setShadow(offset: CGSize(width:0,height:-30), blur:38, color:color(0xA22908,0.58))
    context.setFillColor(color(0xFFC185))
    context.translateBy(x:0,y:-13)
    context.addPath(sheet); context.fillPath()
    context.restoreGState()
    paint(sheet, [0xFFFFFF,0xFFFBED,0xFFD799], from: CGPoint(x:-60,y:184), to: CGPoint(x:120,y:-268))
    let fold = CGMutablePath()
    fold.move(to: CGPoint(x:114,y:-240))
    fold.addCurve(to: CGPoint(x:309,y:-49), control1: CGPoint(x:207,y:-240), control2: CGPoint(x:309,y:-133))
    fold.addCurve(to: CGPoint(x:114,y:-240), control1: CGPoint(x:158,y:-26), control2: CGPoint(x:100,y:-98))
    context.saveGState()
    context.setShadow(offset: CGSize(width:-9,height:10), blur:20, color:color(0xCE6313,0.33))
    context.setFillColor(color(0xFFDA96)); context.addPath(fold); context.fillPath()
    context.restoreGState()
    paint(fold,[0xFFFFFC,0xFFE5AC,0xFFAA53],from:CGPoint(x:146,y:-75),to:CGPoint(x:244,y:-179))
    for x: CGFloat in [-110, 66] {
        let eye = CGPath(roundedRect: CGRect(x:x-39,y:-20,width:78,height:143), cornerWidth:39, cornerHeight:39, transform:nil)
        paint(eye,[0x132624,0x324940],from:CGPoint(x:x,y:110),to:CGPoint(x:x,y:-20))
        if size >= 64 {
            context.setFillColor(color(0xFFFFFF,0.93))
            context.fillEllipse(in:CGRect(x:x-20,y:72,width:25,height:32))
        }
    }
    context.setLineWidth(size <= 32 ? 40 : 29)
    context.setLineCap(.round); context.setStrokeColor(color(0x253A32))
    context.move(to:CGPoint(x:-92,y:-84))
    context.addQuadCurve(to:CGPoint(x:48,y:-84),control:CGPoint(x:-22,y:-163))
    context.strokePath()
    context.restoreGState()
    return bitmap.representation(using: .png, properties: [:])!
}
let sizes = [("icon_16x16.png",16),("icon_16x16@2x.png",32),("icon_32x32.png",32),("icon_32x32@2x.png",64),
             ("icon_128x128.png",128),("icon_128x128@2x.png",256),("icon_256x256.png",256),("icon_256x256@2x.png",512),
             ("icon_512x512.png",512),("icon_512x512@2x.png",1024)]
for (name,size) in sizes { try drawIcon(size:size).write(to:iconset.appendingPathComponent(name)) }
try drawIcon(size:1024).write(to:resources.appendingPathComponent("icon.png"))
for destination in ["frontend/src/icon.png", "website/public/icon.png"] {
    try drawIcon(size:256).write(to:root.appendingPathComponent(destination))
}
let process=Process();process.executableURL=URL(fileURLWithPath:"/usr/bin/iconutil")
process.arguments=["-c","icns",iconset.path,"-o",resources.appendingPathComponent("ciip.icns").path]
try process.run();process.waitUntilExit()
guard process.terminationStatus == 0 else {
    throw NSError(domain: "ciip.icon", code: Int(process.terminationStatus), userInfo: [NSLocalizedDescriptionKey: "iconutil failed to package the iconset"])
}
print("Generated resources/icon.png and resources/ciip.icns (16–1024 px).")
