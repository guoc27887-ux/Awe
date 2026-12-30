// SPDX-License-Identifier: GPL-3.0-only
import SwiftUI

/// 半折时折痕把屏幕分成的两块。坐标从屏幕左上角算起，已经让开折痕本身
struct Fold: Equatable {
    /// 上下两块：立在桌上，像笔记本。左右两块：像翻开的书
    let isTabletop: Bool
    let first: CGRect
    let second: CGRect
}

extension GeometryProxy {
    /// 没有折痕、完全展开、合上时都是空
    var fold: Fold? { nil } // iOS 18 分支：无折叠屏 reservedRegions（iOS 27.1），恒为展开
}
