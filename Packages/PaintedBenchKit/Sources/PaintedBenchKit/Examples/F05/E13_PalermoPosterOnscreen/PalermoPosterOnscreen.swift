import AppIntents
import CoreGraphics
import Foundation
import MultivitaminSupport
import SwiftUI

struct PosterProof: View {
    let work = BenchEntity(work: .poster)
    var body: some View {
        Group {
            if let page = firstPage() {
                Image(decorative: page, scale: 2)
                    .resizable().scaledToFit().frame(maxHeight: 280)
                    .accessibilityLabel(work.work.title)
                    // region: appentityuielements-1
                    // focus: AppEntityUIElement(work, bounds: context.bounds)
                    .appEntityUIElements { context in
                        [AppEntityUIElement(work, bounds: context.bounds)]
                    }
                    // endregion: appentityuielements-1
            }
        }
    }

    // An in-memory proof keeps the exercise independent of a file provider.
    private func firstPage() -> CGImage? {
        let art = VStack(alignment: .leading, spacing: 8) {
            Text("PALERMO").font(.system(size: 42, weight: .black))
            HStack(spacing: 4) {
                ForEach(0..<3) { i in
                    Capsule().fill(i == 1 ? Color.orange : Color.indigo)
                        .rotationEffect(.degrees(i == 1 ? -16 : 16))
                }
            }
            Text("FERIA DE GRÁFICA    /    03").bold()
        }.padding(22).frame(width: 290, height: 380).foregroundStyle(.black).background(.white)
        let bytes = NSMutableData()
        var bounds = CGRect(x: 0, y: 0, width: 290, height: 380)
        guard let sink = CGDataConsumer(data: bytes),
              let pdf = CGContext(consumer: sink, mediaBox: &bounds, nil) else { return nil }
        pdf.beginPDFPage(nil)
        // region: imagerenderer-2
        // focus: ImageRenderer(content: art)
        ImageRenderer(content: art).render { _, draw in draw(pdf) }
        // endregion: imagerenderer-2
        pdf.endPDFPage()
        pdf.closePDF()
        guard let source = CGDataProvider(data: bytes), let page = CGPDFDocument(source)?.page(at: 1),
              let image = CGContext(data: nil, width: 580, height: 760, bitsPerComponent: 8, bytesPerRow: 0,
                                    space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        else { return nil }
        image.scaleBy(x: 2, y: 2)
        image.drawPDFPage(page)
        return image.makeImage()
    }
}

@MainActor func posterReview() -> AnyView { AnyView(PosterProof()) }

enum F05E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let bring = SetBenchWork()
        bring.work = BenchEntity(work: .poster)
        // region: appintent-3
        // focus: bring.perform()
        _ = try await bring.perform()
        // endregion: appintent-3
        return "On the bench · \(CritiqueDesk.shared.current.title)"
    }
}
