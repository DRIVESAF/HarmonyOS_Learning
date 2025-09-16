@Component
export struct Son {
  // 子组件接收父组件传递的数值（父传子）
  @Prop cntFromParent: number

  // 定义事件回调函数类型（子传父）
  private onButtonPressed?: (delta: number) => void

  build() {
    Row() {
      Button('+1')
        .width(80)
        .onClick(() => {
          // 触发回调并传递参数（子传父）
          this.onButtonPressed?.(1)
        })
      Text(`父传值：${this.cntFromParent}`)
        .margin(10)
    }
    .height(56)
  }
}