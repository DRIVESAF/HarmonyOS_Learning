@Entry
@Component
struct ButtonComponentPage {
  @State count: number = 0
  @State isDisabled: boolean = false
  @State isLoading: boolean = false
  @State buttonText: string = '点击我'

  // 模拟异步操作
  private simulateAsyncOperation() {
    this.isLoading = true
    this.buttonText = '加载中...'

    // 模拟网络请求延迟
    setTimeout(() => {
      this.count++
      this.isLoading = false
      this.buttonText = '点击我'
    }, 2000)
  }

  build() {
    Scroll(){
    Column({ space: 20 }) {

      // 计数器显示
      Text(`点击次数: ${this.count}`)
        .fontSize(18)
        .fontColor(Color.Blue)

      // 1. 基础按钮
      Text('基础按钮').fontSize(16).width('90%').textAlign(TextAlign.Start)
      Button('普通按钮')
        .onClick(() => {
          this.count++
        })

      // 2. 不同样式的按钮
      Text('不同样式按钮').fontSize(16).width('90%').textAlign(TextAlign.Start)
      Row({ space: 10 }) {
        Button('主要按钮')
          .type(ButtonType.Capsule)
          .backgroundColor('#007DFF')
          .fontColor(Color.White)

        Button('次要按钮')
          .type(ButtonType.Capsule)
          .backgroundColor('#34C759')
          .fontColor(Color.White)

        Button('警告按钮')
          .type(ButtonType.Capsule)
          .backgroundColor('#FF9500')
          .fontColor(Color.White)
      }

      // 3. 不同形状的按钮
      Text('不同形状按钮').fontSize(16).width('90%').textAlign(TextAlign.Start)
      Row({ space: 10 }) {
        Button('圆形')
          .type(ButtonType.Circle)
          .width(80)
          .height(80)
          .backgroundColor('#007DFF')
          .fontColor(Color.White)

        Button('胶囊')
          .type(ButtonType.Capsule)
          .width(120)
          .height(40)
          .backgroundColor('#34C759')
          .fontColor(Color.White)

        Button('矩形')
          .type(ButtonType.Normal)
          .width(120)
          .height(40)
          .backgroundColor('#FF9500')
          .fontColor(Color.White)
      }

      // 4. 禁用状态按钮
      Text('按钮状态').fontSize(16).width('90%').textAlign(TextAlign.Start)
      Row({ space: 10 }) {
        Button('禁用按钮')
          .enabled(false)

        Button(this.isDisabled ? '已禁用' : '启用/禁用')
          .onClick(() => {
            this.isDisabled = !this.isDisabled
          })
      }

      // 5. 加载状态按钮
      Text('加载状态按钮').fontSize(16).width('90%').textAlign(TextAlign.Start)
      Button(this.buttonText)
        .width(120)
        .enabled(!this.isLoading)
        .onClick(() => {
          this.simulateAsyncOperation()
        })


      // 8. 边框按钮
      Text('边框按钮').fontSize(16).width('90%').textAlign(TextAlign.Start)
      Button('边框样式')
        .width(120)
        .height(40)
        .backgroundColor(Color.Transparent)
        .border({ width: 2, color: '#007DFF' })
        .fontColor('#007DFF')

    }
    }
    .width('100%')
    .height('100%')
    .scrollBar(BarState.Auto)
    .scrollBarColor(Color.Gray)
    .scrollBarWidth(6)
    .layoutWeight(1)
  }
}