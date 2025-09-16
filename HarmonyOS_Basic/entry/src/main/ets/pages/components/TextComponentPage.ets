@Entry
@Component
struct TextComponentPage {
  @State dynamicText: string = "初始文本"
  @State isBold: boolean = false
  @State textColor: Color = Color.Black
  @State selectionStart: number = 0
  @State selectionEnd: number = 0

  build() {
    Column({ space: 20 }) {
      // 1. 基础文本显示
      Text('基础文本')
        .fontSize(16)
        .fontColor(Color.Black)

      Text('Hello HarmonyOS')
        .fontSize(24)
        .textAlign(TextAlign.Center)
        .width('100%')

      Divider().width('100%').color(Color.Gray)

      // 2. 文本样式丰富应用
      Text('文本样式')
        .fontSize(16)
        .fontColor(Color.Black)
        .margin({ top: 10 })

      Text('华丽风格的文本')
        .fontSize(20)
        .fontWeight(this.isBold ? FontWeight.Bold : FontWeight.Normal)
        .fontStyle(FontStyle.Italic)
        .fontColor(this.textColor)
        .decoration({ type: TextDecorationType.Underline, color: Color.Red })
        .letterSpacing(2)
        .onClick(() => {
          this.isBold = !this.isBold
          this.textColor = this.isBold ? Color.Blue : Color.Black
        })

      Divider().width('100%').color(Color.Gray)

      // 3. 文本布局与对齐
      Text('布局与对齐')
        .fontSize(16)
        .fontColor(Color.Black)
        .margin({ top: 10 })

      Text('多行文本显示：这是一段非常长的文本内容，很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长很长')
        .fontSize(14)
        .fontColor(Color.Green)
        .textAlign(TextAlign.Start)
        .maxLines(3)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .lineHeight(20)
        .width('90%')
        .margin({ top: 5, bottom: 5 })

      Divider().width('100%').color(Color.Gray)

      // 4. 文本交互与动态更新
      Text('交互与动态文本')
        .fontSize(16)
        .fontColor(Color.Black)
        .margin({ top: 10 })

      Text(this.dynamicText)
        .fontSize(18)
        .fontColor(Color.Pink)
        .onClick(() => {
          this.dynamicText = "文本已更新！ " + new Date().toLocaleTimeString()
        })

      Button('重置文本')
        .onClick(() => {
          this.dynamicText = "初始文本"
        })
        .width('40%')
        .margin({ top: 10 })

      Divider().width('100%').color(Color.Gray)

      // 5. 富文本与Span组件使用
      Text('富文本')
        .fontSize(16)
        .fontColor(Color.Black)
        .margin({ top: 10 })

      Text() {
        Span('红色粗体')
          .fontColor(Color.Red)
          .fontWeight(FontWeight.Bold)
          .decoration({ type: TextDecorationType.Underline, color: Color.Red })

        Span(' + ')

        Span('绿色下划线')
          .fontColor(Color.Green)
          .decoration({ type: TextDecorationType.Underline, color: Color.Green })

        Span(' + ')

        Span('蓝色斜体')
          .fontColor(Color.Blue)
          .fontStyle(FontStyle.Italic)
      }
      .fontSize(16)
      .width('90%')

      // 6. 文本省略与复制功能
      Text('文本省略')
        .fontSize(16)
        .fontColor(Color.Black)
        .margin({ top: 10 })

      // 长文本省略示例
      Text('这是一段非常非常非常非常非常非常非常非常非常非常非常非常非常非常非常长的测试文本')
        .fontSize(14)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('80%')
        .margin({ top: 5 })

    }
    .width('100%')
    .height('100%')
    .padding(20)
    .alignItems(HorizontalAlign.Start)
  }
}