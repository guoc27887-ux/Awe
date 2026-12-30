// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI

/// iOS 18 兼容垫片：替代 iOS 26 的 Liquid Glass（glassEffect / GlassEffectContainer）。
/// 用 ultraThinMaterial + 细描边近似玻璃质感，业务代码只换调用名。
extension View {
    func aweGlass<S: Shape>(in shape: S) -> some View {
        background(.ultraThinMaterial, in: shape)
            .overlay { shape.stroke(Color.white.opacity(0.18), lineWidth: 0.5) }
    }
}

struct AweGlassContainer<Content: View>: View {
    var spacing: CGFloat? = nil
    @ViewBuilder var content: () -> Content
    var body: some View { content() }
}
