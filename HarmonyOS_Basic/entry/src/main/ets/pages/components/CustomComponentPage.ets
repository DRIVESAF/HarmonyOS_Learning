import { Son } from '../../components/Son'

@Entry
@Component
struct Parent {
  @State parentCounter: number = 0

  // 定义传递给子组件的回调方法
  private handleChildEvent = (delta: number) => {
    this.parentCounter += delta
  }

  build() {
    Column({ space: 20 }) {
      Text(`父组件计数：${this.parentCounter}`)
        .fontSize(20)

      // 使用子组件并建立双向绑定
      Son({
        cntFromParent: this.parentCounter,
        onButtonPressed: this.handleChildEvent
      })
    }
    .width('100%')
    .padding(20)
  }
}